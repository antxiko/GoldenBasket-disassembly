; ==========================================================================
; GOLDEN BASKET - MSX (Opera Soft) - el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l03a0h:	equ 0x003a0
l82cah:	equ 0x082ca

; ----------------------------------------------------------------------
; DATOS jp_viejo: Un salto al cargador que no se usa: el juego entra en 0x0103
;   0x0100..0x0103  (3 bytes)
DATA_jp_viejo:
	defb 0c3h,000h,0c0h	; 0100

; ======================================================================
; CODIGO 0x0103..0x011f  (28 bytes)
; ======================================================================


arranca:		; El Z80 a punto, la clave y la primera partida
	di			;0103   ; sin interrupciones mientras: la ranura de la RAM
	ld (08ad5h),a		;0104   ; guarda la ranura de la RAM
	ld sp,0c000h		;0107
	call pide_la_clave		;010a   ; hasta que se acierta
	call quita_el_ret		;010d   ; enciende el gancho, y prepara la tabla de dar la vuelta
otra_partida:		; Aqui se vuelve al acabar y al abandonar
	ld sp,0c000h		;0110
	call empieza		;0113   ; el menu, el marcador a cero y todos en su sitio
vuelta:		; Llama una y otra vez a la rutina de cada imagen
	call salta_al_estado		;0116   ; salta a la rutina que diga 0x011F
	jr vuelta		;0119   ; llama una y otra vez a la rutina de cada imagen
salta_al_estado:		; Salta a la rutina que diga 0x011F
	ld hl,(0011fh)		;011b   ; la rutina de cada imagen
	jp (hl)			;011e   ; salta a la rutina de cada imagen

; ----------------------------------------------------------------------
; DATOS estado: La rutina de cada imagen
;   0x011f..0x0121  (2 bytes)
DATA_estado:
	defb 079h,002h	; 011f

; ----------------------------------------------------------------------
; DATOS cuadro: Donde se monta la pantalla: 0xA000
;   0x0121..0x0123  (2 bytes)
DATA_cuadro:
	defb 000h,0a0h	; 0121

; ----------------------------------------------------------------------
; DATOS espacio: El dibujo del espacio
;   0x0123..0x012b  (8 bytes)
DATA_espacio:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0123  ........

; ----------------------------------------------------------------------
; DATOS cifras: Del 0 al 9, ocho lineas cada una; en negativo
;   0x012b..0x017b  (80 bytes)
DATA_cifras:
	defb 0ffh,0c3h,09dh,0adh,0b5h,0b9h,0c3h,0ffh,0ffh,0f7h,0e7h,0f7h,0f7h,0f7h,0e3h,0ffh	; 012b  ................
	defb 0ffh,083h,0fdh,0c3h,0bfh,0bdh,081h,0ffh,0ffh,083h,0fdh,0e3h,0fdh,0bdh,081h,0ffh	; 013b  ................
	defb 0ffh,0bdh,0bdh,0c1h,0fdh,0fdh,0f9h,0ffh,0ffh,0c1h,0bfh,083h,0fdh,0bdh,081h,0ffh	; 014b  ................
	defb 0ffh,0c1h,0bfh,083h,0bdh,0bdh,0c3h,0ffh,0ffh,081h,0fdh,0fbh,0fbh,0f7h,0f7h,0ffh	; 015b  ................
	defb 0ffh,0c3h,0bdh,0c3h,0bdh,0bdh,081h,0ffh,0ffh,0c1h,0bdh,0c1h,0fdh,0fdh,0f9h,0ffh	; 016b  ................

; ----------------------------------------------------------------------
; DATOS letras: De la A a la Z
;   0x017b..0x024b  (208 bytes)
DATA_letras:
	defb 0ffh,0c3h,099h,099h,081h,099h,099h,0ffh,0ffh,083h,099h,083h,099h,099h,083h,0ffh	; 017b  ................
	defb 0ffh,0c1h,09fh,09fh,09fh,09fh,0c1h,0ffh,0ffh,083h,099h,099h,099h,099h,083h,0ffh	; 018b  ................
	defb 0ffh,081h,09fh,087h,09fh,09fh,081h,0ffh,0ffh,081h,09fh,087h,09fh,09fh,09fh,0ffh	; 019b  ................
	defb 0ffh,0c1h,09fh,09fh,091h,099h,0c1h,0ffh,0ffh,099h,099h,081h,099h,099h,099h,0ffh	; 01ab  ................
	defb 0ffh,0c3h,0e7h,0e7h,0e7h,0e7h,0c3h,0ffh,0ffh,0f9h,0f9h,0f9h,099h,099h,0c3h,0ffh	; 01bb  ................
	defb 0ffh,099h,099h,087h,093h,099h,099h,0ffh,0ffh,09fh,09fh,09fh,09fh,09fh,081h,0ffh	; 01cb  ................
	defb 0ffh,0bdh,099h,081h,099h,099h,099h,0ffh,0ffh,0b9h,099h,089h,091h,099h,099h,0ffh	; 01db  ................
	defb 0ffh,0c3h,099h,099h,099h,099h,0c3h,0ffh,0ffh,083h,099h,099h,083h,09fh,09fh,0ffh	; 01eb  ................
	defb 0ffh,0c3h,099h,099h,09dh,093h,0c9h,0ffh,0ffh,083h,099h,099h,083h,099h,099h,0ffh	; 01fb  ................
	defb 0ffh,0c1h,09fh,0c3h,0f9h,0f9h,083h,0ffh,0ffh,081h,0e7h,0e7h,0e7h,0e7h,0e7h,0ffh	; 020b  ................
	defb 0ffh,099h,099h,099h,099h,099h,0c3h,0ffh,0ffh,099h,099h,099h,099h,0dbh,0e7h,0ffh	; 021b  ................
	defb 0ffh,099h,099h,099h,081h,099h,0bdh,0ffh,0ffh,099h,0c3h,0e7h,0c3h,099h,0bdh,0ffh	; 022b  ................
	defb 0ffh,099h,099h,0dbh,0e7h,0e7h,0e7h,0ffh,0ffh,081h,0f3h,0e7h,0cfh,09fh,081h,0ffh	; 023b  ................

; ----------------------------------------------------------------------
; DATOS cursor_del_menu: El dibujo que va delante de la elegida
;   0x024b..0x0253  (8 bytes)
DATA_cursor_del_menu:
	defb 08fh,0b7h,0abh,0a5h,0a5h,0abh,0b7h,08fh	; 024b  ........

; ======================================================================
; CODIGO 0x0253..0x0be3  (2448 bytes)
; ======================================================================


empieza:		; El menu, el marcador a cero y todos en su sitio
	call valores_del_principio		;0253   ; un jugador, cuatro minutos y la dificultad mas baja, solo al cargar
	call menu_y_marcador		;0256   ; la musica, los menus y el marcador
	ld a,001h		;0259   ; quien los ha metido: 1
	call suma_puntos		;025b   ; en el marcador de quien los ha metido
	ld a,002h		;025e   ; quien los ha metido: 2
	call suma_puntos		;0260   ; en el marcador de quien los ha metido
	call pinta_minutos		;0263   ; en el marcador
	call pinta_segundos		;0266   ; en el marcador
	call pinta_treinta_segundos		;0269   ; lo que queda de posesion
	call pinta_la_parte		;026c   ; primera o segunda
	call borra_fichas		;026f   ; las fichas de los que se mueven, a cero, con sus dos marcas
	xor a			;0272   ; A a cero, para las fichas de la lista, desde la numero A
	call crea_desde		;0273   ; las fichas de la lista, desde la numero A
	jp crea_el_balon		;0276   ; su ficha
una_imagen:		; Los mandos, la pausa, y todo lo que se mueve
	ld a,(08c34h)		;0279   ; el mando del 1
	ld (08c36h),a		;027c   ; guarda el mando del 1, en la imagen anterior
	ld a,(08c35h)		;027f   ; el mando del 2
	ld (08c37h),a		;0282   ; guarda el mando del 2, en la imagen anterior
	call lee_los_mandos		;0285   ; los de los dos jugadores
	call mira_pausa		;0288   ; la tecla de abandonar y la de pausa
	call mueve_y_pinta		;028b   ; todas las fichas, la ventana y la pantalla
	jp nada		;028e   ; un ret
nada:		; Un ret: no hace nada
	ret			;0291   ; aqui no hay nada que hacer
borra_variables:		; Las del partido, a cero
	ld hl,08f11h		;0292   ; el final de las variables
	ld de,08c40h		;0295   ; la marca de antes de las fichas
	or a			;0298   ; sin acarreo, para restar bien
	sbc hl,de		;0299   ; el final de las variables - la marca de antes de las fichas
	push hl			;029b   ; HL pasa a BC
	pop bc			;029c   ; y ya esta en BC
	ld hl,08c40h		;029d   ; la marca de antes de las fichas
	ld (hl),000h		;02a0   ; 0, en la marca de antes de las fichas
	inc de			;02a2   ; DE al byte siguiente de la marca de antes de las fichas
	ldir		;02a3   ; copia la marca de antes de las fichas en: la marca de antes de las fichas
	ret			;02a5   ; fin de borra_variables
valores_del_principio:		; Un jugador, cuatro minutos y la dificultad mas baja, solo al cargar
	call borra_variables		;02a6   ; las del partido, a cero
	ld a,(08c33h)		;02a9   ; si ya se han puesto los valores del principio
	or a			;02ac   ; si ya se han puesto los valores del principio: es cero?
	ret nz			;02ad   ; sale de valores_del_principio si no es cero: si ya se han puesto los valores del principio
	ld a,001h		;02ae   ; 1, para si ya se han puesto los valores del principio
	ld (08c33h),a		;02b0   ; guarda si ya se han puesto los valores del principio
	ld (08c38h),a		;02b3   ; guarda si el 1 juega con teclas
	ld (08c39h),a		;02b6   ; guarda si el 2 juega con teclas
	ld (08c3bh),a		;02b9   ; guarda quien lleva el equipo 1
	ld a,050h		;02bc   ; 0x50, para la dificultad
	ld (08c3eh),a		;02be   ; guarda la dificultad
	ld a,004h		;02c1   ; 4, para los minutos de cada parte
	ld (08c3fh),a		;02c3   ; guarda los minutos de cada parte
	ret			;02c6   ; fin de valores_del_principio
borra_fichas:		; Las fichas de los que se mueven, a cero, con sus dos marcas
	ld hl,08c40h		;02c7   ; la marca de antes de las fichas
	ld de,08c41h		;02ca   ; las fichas, a cero
	ld (hl),000h		;02cd   ; 0, en la marca de antes de las fichas
	ld bc,00264h		;02cf   ; 612 bytes
	ldir		;02d2   ; copia la marca de antes de las fichas en: las fichas, a cero
	ld a,0ffh		;02d4   ; 0xFF, para la marca de antes de las fichas
	ld (08c40h),a		;02d6   ; guarda la marca de antes de las fichas
	ld (08ea4h),a		;02d9   ; guarda la marca de despues de las fichas
	ret			;02dc   ; fin de borra_fichas
mira_pausa:		; La tecla de abandonar y la de pausa
	ld a,(08c34h)		;02dd   ; el mando del 1
	bit 7,a		;02e0   ; abandonar?
	jr z,mira_pausa_1		;02e2   ; no: adelante, a 0x02E7: hasta que se suelte la pausa
	jp vuelve_al_menu		;02e4   ; en la segunda parte, los mandos vuelven a su equipo
mira_pausa_1:
	bit 6,a		;02e7   ; pausa?
	ret z			;02e9   ; sale de mira_pausa si es cero
	call espera_soltar		;02ea   ; hasta que se suelte la pausa
	call espera_pausa		;02ed   ; hasta que se vuelva a pulsar
espera_soltar:		; Hasta que se suelte la pausa
	call lee_los_mandos		;02f0   ; los de los dos jugadores
	ld a,(08c34h)		;02f3   ; el mando del 1
	bit 6,a		;02f6   ; pausa?
	jr nz,espera_soltar		;02f8   ; si: hasta que se suelte la pausa
	ret			;02fa   ; fin de espera_soltar
espera_pausa:		; Hasta que se vuelva a pulsar
	call lee_los_mandos		;02fb   ; los de los dos jugadores
	ld a,(08c34h)		;02fe   ; el mando del 1
	bit 6,a		;0301   ; pausa?
	jr z,espera_pausa		;0303   ; no: hasta que se vuelva a pulsar
	ret			;0305   ; fin de espera_pausa
calla:		; Los tres canales, en silencio
	ld hl,099e5h		;0306   ; el silencio
	ld de,099e5h		;0309   ; el silencio
	ld bc,099e5h		;030c   ; el silencio
	jp pon_musica		;030f   ; HL, DE y BC, las tres partituras
musica_del_principio:		; Las tres voces de la musica
	ld hl,09941h		;0312   ; la musica, voz A
	ld de,09972h		;0315   ; la musica, voz B
	ld bc,0999dh		;0318   ; la musica, voz C
	jp pon_musica		;031b   ; HL, DE y BC, las tres partituras
vuelve_al_menu:		; En la segunda parte, los mandos vuelven a su equipo
	ld a,(08ebbh)		;031e   ; que parte es
	cp 002h		;0321   ; que parte es: 2?
	jp c,otra_partida		;0323   ; si: aqui se vuelve al acabar y al abandonar
	ld a,(08c3bh)		;0326   ; quien lleva el equipo 1
	ld hl,(08c3ch)		;0329   ; quien lleva el equipo 2
	ld (08c3ch),a		;032c   ; guarda quien lleva el equipo 2
	ld a,l			;032f   ; quien lleva el equipo 2, byte bajo, a A
	ld (08c3bh),a		;0330   ; guarda quien lleva el equipo 1
	jp otra_partida		;0333   ; aqui se vuelve al acabar y al abandonar
menu_y_marcador:		; La musica, los menus y el marcador
	xor a			;0336   ; A a cero, para si ya se ve la pista
	ld (08c32h),a		;0337   ; guarda si ya se ve la pista
	call musica_del_principio		;033a   ; las tres voces de la musica
	call los_menus		;033d   ; hasta que se elige JUEGA 1, JUEGAN 2 o MODO DEMO
	ld a,001h		;0340   ; 1, para si ya se ve la pista
	ld (08c32h),a		;0342   ; guarda si ya se ve la pista
	call pinta_el_marcador		;0345   ; el panel de arriba
	call pinta_la_parte		;0348   ; primera o segunda
	ld hl,00c06h		;034b   ; las fichas del partido
	ld (0776ch),hl		;034e   ; guarda la lista de fichas que se crea
	ret			;0351   ; fin de menu_y_marcador
los_menus:		; Hasta que se elige JUEGA 1, JUEGAN 2 o MODO DEMO
	ld a,0a1h		;0352   ; 0xA1, para el color de los recuadros
	ld (08c31h),a		;0354   ; guarda el color de los recuadros
	call pon_menu_principal		;0357   ; el primero de todos
	call borra_la_pantalla		;035a   ; puntos y colores
	call pinta_los_dibujos		;035d   ; los dos del menu
un_menu:		; Pinta el que toca y espera una orden
	ld ix,00f78h		;0360   ; el recuadro del menu
	ld hl,(08f0ch)		;0364   ; el menu que hay
	ld de,(08f10h)		;0367   ; el menu de antes
	or a			;036b   ; sin acarreo, para restar bien
	sbc hl,de		;036c   ; el menu que hay - el menu de antes
	call nz,pinta_recuadro		;036e   ; sus rectangulos, y su color
	ld hl,(08f0ch)		;0371   ; el menu que hay
	ld (08f10h),hl		;0374   ; guarda el menu de antes
	ld a,(08f0bh)		;0377   ; la opcion elegida
	ld ix,(08f0ch)		;037a   ; el menu que hay
	call pinta_opciones		;037e   ; cada opcion, con el cursor delante de la elegida
	xor a			;0381   ; A a cero, para si ya se juega
	ld (08f0eh),a		;0382   ; guarda si ya se juega
	call mueve_la_opcion		;0385   ; arriba, abajo o disparo
	ld a,(08f0eh)		;0388   ; si ya se juega
	or a			;038b   ; si ya se juega: es cero?
	jr z,un_menu		;038c   ; si: pinta el que toca y espera una orden
	ret			;038e   ; fin de un_menu
pinta_opciones:		; Cada opcion, con el cursor delante de la elegida
	ld b,000h		;038f
	inc ix		;0391   ; IX al byte siguiente: cuantas opciones, o el texto
pinta_opciones_1:
	ld l,(ix+000h)		;0393   ; cuantas opciones, o el texto
	ld h,(ix+001h)		;0396   ; el texto, byte alto
	ld de,0ffffh		;0399   ; 65535: para restarlo
	or a			;039c   ; sin acarreo
	push hl			;039d   ; guarda HL: hace falta para otra cosa
	sbc hl,de		;039e   ; HL - 65535: para restarlo
L_03A0:
	pop hl			;03a0   ; HL otra vez, como en 0x039D
	ret z			;03a1   ; sale de pinta_opciones si es cero
	ld c,020h		;03a2   ; 0x20, para C en 3: para sumarlo
	cp b			;03a4
	jr nz,pinta_opciones_2		;03a5   ; no: adelante, a 0x03A9: cuantas opciones, o el texto
	ld c,03ah		;03a7   ; 0x3A, para C en 3: para sumarlo
pinta_opciones_2:
	ld de,00003h		;03a9   ; 3: para sumarlo
	add hl,de			;03ac   ; HL + 3: para sumarlo
	ld (hl),c			;03ad   ; guarda C en 3: para sumarlo
	ld l,(ix+000h)		;03ae   ; cuantas opciones, o el texto
	ld h,(ix+001h)		;03b1   ; el texto, byte alto
	push hl			;03b4   ; HL pasa a IY
	pop iy		;03b5   ; y ya esta en IY
	push ix		;03b7   ; guarda IX mientras llama a escribe
	push bc			;03b9   ; guarda BC mientras llama a escribe
	push af			;03ba   ; guarda A y banderas mientras llama a escribe
	call escribe		;03bb   ; un texto con sus ordenes, hasta el cero
	pop af			;03be   ; A y banderas otra vez, como en 0x03BA
	pop bc			;03bf   ; BC otra vez, como en 0x03B9
	pop ix		;03c0   ; IX otra vez, como en 0x03B7
	inc ix		;03c2   ; IX al byte siguiente
	inc ix		;03c4   ; IX al byte siguiente
	inc ix		;03c6   ; IX al byte siguiente
	inc ix		;03c8   ; IX al byte siguiente
	inc b			;03ca
	jp pinta_opciones_1		;03cb   ; atras, a 0x0393: cuantas opciones, o el texto
rutina_de_la_opcion:		; HL, la que toca a la opcion A
	ld b,000h		;03ce
	inc ix		;03d0   ; IX al byte siguiente: cuantas opciones, o el texto
rutina_de_la_opcion_1:
	ld l,(ix+000h)		;03d2   ; cuantas opciones, o el texto
	ld h,(ix+001h)		;03d5   ; el texto, byte alto
	ld de,0ffffh		;03d8   ; 65535: para restarlo
	or a			;03db   ; sin acarreo
	push hl			;03dc   ; guarda HL: hace falta para otra cosa
	sbc hl,de		;03dd   ; HL - 65535: para restarlo
	pop hl			;03df   ; HL otra vez: su rutina
	ret z			;03e0   ; sale de rutina_de_la_opcion si es cero
	cp b			;03e1
	jr nz,rutina_de_la_opcion_2		;03e2   ; no: adelante, a 0x03EB
	ld l,(ix+002h)		;03e4   ; su rutina
	ld h,(ix+003h)		;03e7   ; su rutina, byte alto
	ret			;03ea   ; fin de rutina_de_la_opcion
rutina_de_la_opcion_2:
	inc ix		;03eb   ; IX al byte siguiente
	inc ix		;03ed   ; IX al byte siguiente
	inc ix		;03ef   ; IX al byte siguiente
	inc ix		;03f1   ; IX al byte siguiente
	inc b			;03f3
	jp rutina_de_la_opcion_1		;03f4   ; atras, a 0x03D2: cuantas opciones, o el texto
mueve_la_opcion:		; Arriba, abajo o disparo
	call espera_y_suelta		;03f7   ; una tecla del menu, y a que la suelten
	bit 4,a		;03fa   ; bit 4 de A?
	jr nz,elige_opcion		;03fc   ; si: salta a su rutina
	ld c,0ffh		;03fe
	bit 0,a		;0400   ; bit 0 de A?
	jr nz,mueve_la_opcion_1		;0402   ; si: adelante, a 0x0409: el menu que hay
	ld c,001h		;0404
	bit 1,a		;0406   ; bit 1 de A?
	ret z			;0408   ; sale de mueve_la_opcion si es cero
mueve_la_opcion_1:
	ld ix,(08f0ch)		;0409   ; el menu que hay
	ld a,(08f0bh)		;040d   ; la opcion elegida
	add a,c			;0410   ; la opcion elegida + C
	jp m,mueve_la_opcion_2		;0411   ; por debajo de la primera: a la ultima
	cp (ix+000h)		;0414   ; cuantas opciones
	jr c,mueve_la_opcion_3		;0417   ; si: adelante, a 0x0420: la opcion elegida
	xor a			;0419   ; A a cero, para la opcion elegida
	jr mueve_la_opcion_3		;041a   ; adelante, a 0x0420: la opcion elegida
mueve_la_opcion_2:
	ld a,(ix+000h)		;041c   ; cuantas opciones
	dec a			;041f   ; cuantas opciones - 1
mueve_la_opcion_3:
	ld (08f0bh),a		;0420   ; guarda la opcion elegida
	ret			;0423   ; fin de mueve_la_opcion
elige_opcion:		; Salta a su rutina
	ld a,(08f0bh)		;0424   ; la opcion elegida
	ld ix,(08f0ch)		;0427   ; el menu que hay
	call rutina_de_la_opcion		;042b   ; HL, la que toca a la opcion A
	jp (hl)			;042e   ; salta a donde diga HL
pon_menu_principal:		; El primero de todos
	ld hl,00f92h		;042f   ; el menu principal
	ld (08f0ch),hl		;0432   ; guarda el menu que hay
	xor a			;0435   ; A a cero, para la opcion elegida
	ld (08f0bh),a		;0436   ; guarda la opcion elegida
	ret			;0439   ; fin de pon_menu_principal
menu_jugadores:		; JUEGA 1, JUEGAN 2 o MODO DEMO
	xor a			;043a   ; A a cero, para la opcion elegida
	ld (08f0bh),a		;043b   ; guarda la opcion elegida
	ld hl,00febh		;043e   ; el menu de jugadores
	ld (08f0ch),hl		;0441   ; guarda el menu que hay
	ret			;0444   ; fin de menu_jugadores
juega_uno:		; El jugador 1 contra el MSX
	ld a,001h		;0445   ; 1, para quien lleva el equipo 1
	ld (08c3bh),a		;0447   ; guarda quien lleva el equipo 1
	xor a			;044a   ; A a cero, para quien lleva el equipo 2
	ld (08c3ch),a		;044b   ; guarda quien lleva el equipo 2
	ld (08c3ah),a		;044e   ; guarda si juegan dos
	jp pon_menu_principal		;0451   ; el primero de todos
juegan_dos:		; Un equipo cada uno
	ld a,001h		;0454   ; 1, para quien lleva el equipo 1
	ld (08c3bh),a		;0456   ; guarda quien lleva el equipo 1
	ld (08c3ah),a		;0459   ; guarda si juegan dos
	ld a,002h		;045c   ; 2, para quien lleva el equipo 2
	ld (08c3ch),a		;045e   ; guarda quien lleva el equipo 2
	jp pon_menu_principal		;0461   ; el primero de todos
modo_demo:		; El MSX contra el MSX, a veinte minutos
	xor a			;0464   ; A a cero, para quien lleva el equipo 1
	ld (08c3bh),a		;0465   ; guarda quien lleva el equipo 1
	ld a,003h		;0468   ; 3, para quien lleva el equipo 2
	ld (08c3ch),a		;046a   ; guarda quien lleva el equipo 2
	ld a,014h		;046d   ; 0x14, para los minutos de cada parte
	ld (08c3fh),a		;046f   ; guarda los minutos de cada parte
	jp a_jugar		;0472   ; calla la musica y empieza la primera parte
menu_controles:		; JUGADOR 1 o JUGADOR 2
	xor a			;0475   ; A a cero, para la opcion elegida
	ld (08f0bh),a		;0476   ; guarda la opcion elegida
	ld hl,01022h		;0479   ; el menu de controles
	ld (08f0ch),hl		;047c   ; guarda el menu que hay
	ret			;047f   ; fin de menu_controles
menu_jugador_1:		; TECLADO, JOYSTIK 1 o REDEFINE
	xor a			;0480   ; A a cero, para la opcion elegida
	ld (08f0bh),a		;0481   ; guarda la opcion elegida
	ld hl,0102dh		;0484   ; el menu del jugador 1
	ld (08f0ch),hl		;0487   ; guarda el menu que hay
	ret			;048a   ; fin de menu_jugador_1
menu_jugador_2:		; TECLADO, JOYSTIK 2 o REDEFINE
	xor a			;048b   ; A a cero, para la opcion elegida
	ld (08f0bh),a		;048c   ; guarda la opcion elegida
	ld hl,0103ch		;048f   ; el menu del jugador 2
	ld (08f0ch),hl		;0492   ; guarda el menu que hay
	ret			;0495   ; fin de menu_jugador_2
teclado_1:		; El jugador 1, con teclas
	ld a,001h		;0496   ; 1, para si el 1 juega con teclas
	ld (08c38h),a		;0498   ; guarda si el 1 juega con teclas
	jp pon_menu_principal		;049b   ; el primero de todos
palanca_1:		; El jugador 1, con palanca
	xor a			;049e   ; A a cero, para si el 1 juega con teclas
	ld (08c38h),a		;049f   ; guarda si el 1 juega con teclas
	jp pon_menu_principal		;04a2   ; el primero de todos
redefine_1:		; Pide sus cinco teclas
	ld a,001h		;04a5   ; 1, para si el 1 juega con teclas
	ld (08c38h),a		;04a7   ; guarda si el 1 juega con teclas
	call pide_teclas_1		;04aa   ; ARRIBA, ABAJO, IZQUIERDA, DERECHA y DISPARO
	jp pon_menu_principal		;04ad   ; el primero de todos
teclado_2:		; El jugador 2, con teclas
	ld a,001h		;04b0   ; 1, para si el 2 juega con teclas
	ld (08c39h),a		;04b2   ; guarda si el 2 juega con teclas
	jp pon_menu_principal		;04b5   ; el primero de todos
palanca_2:		; El jugador 2, con palanca
	xor a			;04b8   ; A a cero, para si el 2 juega con teclas
	ld (08c39h),a		;04b9   ; guarda si el 2 juega con teclas
	jp pon_menu_principal		;04bc   ; el primero de todos
redefine_2:		; Pide sus cinco teclas
	ld a,001h		;04bf   ; 1, para si el 2 juega con teclas
	ld (08c39h),a		;04c1   ; guarda si el 2 juega con teclas
	call pide_teclas_2		;04c4   ; lo mismo, para el jugador 2
	jp pon_menu_principal		;04c7   ; el primero de todos
pide_numero:		; DIFICULTAD o TIEMPO: un numero del 0 al 9
	ld ix,00f78h		;04ca   ; el recuadro del menu
	call pinta_recuadro		;04ce   ; sus rectangulos, y su color
	call elige_numero		;04d1   ; arriba, abajo y disparo
	ld ix,00f78h		;04d4   ; el recuadro del menu
	call pinta_recuadro		;04d8   ; sus rectangulos, y su color
	ret			;04db   ; fin de pide_numero
elige_numero:		; Arriba, abajo y disparo
	xor a			;04dc   ; A a cero, para el numero que se elige
	ld (08f0fh),a		;04dd   ; guarda el numero que se elige
elige_numero_1:
	call pinta_numero		;04e0   ; AMATEUR, PROFESIONAL o N B A
	call espera_y_suelta		;04e3   ; una tecla del menu, y a que la suelten
	bit 4,a		;04e6   ; bit 4 de A?
	jp nz,numero_elegido		;04e8   ; si: lo pasa a dificultad, de 50 a 140, o a minutos, de 2 a 20
	ld c,001h		;04eb
	bit 0,a		;04ed   ; bit 0 de A?
	jr nz,elige_numero_2		;04ef   ; si: adelante, a 0x04F7: que se elige
	ld c,0ffh		;04f1
	bit 1,a		;04f3   ; bit 1 de A?
	jr z,elige_numero_1		;04f5   ; no: atras, a 0x04E0: AMATEUR, PROFESIONAL o N B A
elige_numero_2:
	ld a,(08f0fh)		;04f7   ; el numero que se elige
	add a,c			;04fa   ; el numero que se elige + C
	jp p,elige_numero_3		;04fb   ; no baja de cero: mira si se pasa
	ld a,009h		;04fe
	jr elige_numero_4		;0500   ; adelante, a 0x0507: el numero que se elige
elige_numero_3:
	cp 00ah		;0502   ; 0x0A?
	jr c,elige_numero_4		;0504   ; si: adelante, a 0x0507: el numero que se elige
	xor a			;0506   ; A a cero, para el numero que se elige
elige_numero_4:
	ld (08f0fh),a		;0507   ; guarda el numero que se elige
	jr elige_numero_1		;050a   ; atras, a 0x04E0: AMATEUR, PROFESIONAL o N B A
numero_elegido:		; Lo pasa a dificultad, de 50 a 140, o a minutos, de 2 a 20
	ld a,(08f0bh)		;050c   ; la opcion elegida
	cp 002h		;050f   ; la opcion elegida: 2?
	jr nz,numero_elegido_3		;0511   ; no: adelante, a 0x0527: que se elige
	ld a,(08f0fh)		;0513   ; el numero que se elige
	or a			;0516   ; el numero que se elige: es cero?
	jr z,numero_elegido_2		;0517   ; si: adelante, a 0x051F: la dificultad
	ld b,a			;0519   ; el numero que se elige, a B
	xor a			;051a   ; A a cero, para la dificultad
numero_elegido_1:
	add a,00ah		;051b   ; A + 0x0A
	djnz numero_elegido_1		;051d   ; repite desde 0x051B, B vueltas: la dificultad
numero_elegido_2:
	add a,032h		;051f   ; A + 0x32
	ld (08c3eh),a		;0521   ; guarda la dificultad
	jp pon_menu_principal		;0524   ; el primero de todos
numero_elegido_3:
	ld a,(08f0fh)		;0527   ; el numero que se elige
	or a			;052a   ; el numero que se elige: es cero?
	jr z,numero_elegido_5		;052b   ; si: adelante, a 0x0533: los minutos de cada parte
	ld b,a			;052d   ; el numero que se elige, a B
	xor a			;052e   ; A a cero, para los minutos de cada parte
numero_elegido_4:
	add a,002h		;052f   ; A + 2
	djnz numero_elegido_4		;0531   ; repite desde 0x052F, B vueltas: los minutos de cada parte
numero_elegido_5:
	add a,002h		;0533   ; A + 2
	ld (08c3fh),a		;0535   ; guarda los minutos de cada parte
	jp pon_menu_principal		;0538   ; el primero de todos
pinta_numero:		; AMATEUR, PROFESIONAL o N B A; o los minutos
	ld a,(08f0bh)		;053b   ; la opcion elegida
	cp 002h		;053e   ; la opcion elegida: 2?
	jr nz,pinta_numero_2		;0540   ; no: adelante, a 0x0569: que se elige
	ld a,(08f0fh)		;0542   ; el numero que se elige
	ld iy,0109ch		;0545   ; AMATEUR
	cp 004h		;0549   ; el numero que se elige: 4?
	jr c,pinta_numero_1		;054b   ; si: adelante, a 0x0559: un texto con sus ordenes, hasta el cero
	ld iy,010abh		;054d   ; PROFESIONAL
	cp 007h		;0551   ; el numero que se elige: 7?
	jr c,pinta_numero_1		;0553   ; si: adelante, a 0x0559: un texto con sus ordenes, hasta el cero
	ld iy,010bah		;0555   ; N B A
pinta_numero_1:
	call escribe		;0559   ; un texto con sus ordenes, hasta el cero
	ld a,(08f0fh)		;055c   ; el numero que se elige
	ld hl,010cfh		;055f   ; las cifras de la dificultad
	ld iy,010c9h		;0562   ; donde va la dificultad
	jp pinta_numero_3		;0566   ; adelante, a 0x057D
pinta_numero_2:
	ld a,(08f0fh)		;0569   ; el numero que se elige
	ld iy,010e3h		;056c   ; MINUTOS
	call escribe		;0570   ; un texto con sus ordenes, hasta el cero
	ld a,(08f0fh)		;0573   ; el numero que se elige
	ld hl,010f4h		;0576   ; las cifras de los minutos
	ld iy,010eeh		;0579   ; donde van los minutos
pinta_numero_3:
	push iy		;057d   ; IY pasa a DE
	pop de			;057f   ; y ya esta en DE
	inc de			;0580   ; DE al byte siguiente, para la proxima
	inc de			;0581   ; DE al byte siguiente, para la proxima
	inc de			;0582   ; DE al byte siguiente, para la proxima
	add a,a			;0583   ; el numero que se elige + el numero que se elige
	ld c,a			;0584   ; el numero que se elige + el numero que se elige, a C
	ld b,000h		;0585   ; B a cero: solo cuenta C
	add hl,bc			;0587   ; las cifras de los minutos + BC
	ld c,(hl)			;0588   ; C, byte bajo de las cifras de los minutos
	inc hl			;0589   ; HL al byte siguiente de las cifras de los minutos
	ld b,(hl)			;058a   ; B, byte alto de las cifras de los minutos
	ex de,hl			;058b   ; HL pasa a DE: las cifras de los minutos
	ld (hl),c			;058c   ; guarda las cifras de los minutos
	inc hl			;058d   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;058e   ; guarda las cifras de los minutos
	jp escribe		;058f   ; un texto con sus ordenes, hasta el cero
a_jugar:		; Calla la musica y empieza la primera parte
	call calla		;0592   ; los tres canales, en silencio
	ld a,001h		;0595   ; 1, para si ya se ve la pista
	ld (08c32h),a		;0597   ; guarda si ya se ve la pista
	ld (08f0eh),a		;059a   ; guarda si ya se juega
	ld (08ebbh),a		;059d   ; guarda que parte es
	ret			;05a0   ; fin de a_jugar
pinta_los_dibujos:		; Los dos del menu
	ld b,010h		;05a1   ; linea: 0x10
	ld c,008h		;05a3   ; columna: 8
	ld hl,06d28h		;05a5   ; el primer dibujo del menu
	call pinta_dibujo_a_pantalla		;05a8   ; puntos y colores, en B y C
	ld b,010h		;05ab   ; linea: 0x10
	ld c,090h		;05ad   ; columna: 0x90
	ld hl,06e14h		;05af   ; el segundo dibujo del menu
	jp pinta_dibujo_a_pantalla		;05b2   ; puntos y colores, en B y C
t_balon:		; Mira si se ha salido, mientras se juega
	ld a,(08eadh)		;05b5   ; en que esta el juego
	or a			;05b8   ; en que esta el juego: es cero?
	jr nz,t_balon_1		;05b9   ; no: adelante, a 0x05C0: si se ha salido, y por donde
	ld (ix+003h),00bh		;05bb   ; estado: 0x0B
	ret			;05bf   ; fin de t_balon
t_balon_1:
	cp 001h		;05c0   ; en que esta el juego: se juega?
	ret nz			;05c2   ; sale de t_balon si no es igual
	ld a,(08ec8h)		;05c3   ; si se ha salido, y por donde
	or a			;05c6   ; si se ha salido, y por donde: es cero?
	jr z,balon_se_sale		;05c7   ; si: por la banda o por el fondo
	ld hl,08ec9h		;05c9   ; cuenta desde que salio
	inc (hl)			;05cc   ; cuenta desde que salio + 1
	ld a,(hl)			;05cd   ; lee cuenta desde que salio
	cp 003h		;05ce   ; cuenta desde que salio: 3?
	ret c			;05d0   ; sale de t_balon si es menor
	ld hl,(08ecah)		;05d1   ; X por donde salio
	ld (08e90h),hl		;05d4   ; guarda X del balon
	ld hl,(08ecch)		;05d7   ; Y por donde salio
	ld (08e8eh),hl		;05da   ; guarda Y del balon
	ld a,(08ec8h)		;05dd   ; si se ha salido, y por donde
	cp 001h		;05e0   ; si se ha salido, y por donde: 1?
	jp z,fuera		;05e2   ; si: FUERA, y saca el otro equipo
	jp aparta_del_fondo		;05e5   ; el saque, fuera de la pista
balon_se_sale:		; Por la banda o por el fondo
	ld a,(08e95h)		;05e8   ; altura del balon
	cp 011h		;05eb   ; altura del balon: 0x11?
	ret nc			;05ed   ; sale de balon_se_sale si es mayor o igual (altura del balon)
	ld a,(08e85h)		;05ee   ; donde esta el balon
	cp 001h		;05f1   ; donde esta el balon: lo lleva el 1?
	ret c			;05f3   ; sale de balon_se_sale si es menor (donde esta el balon)
	cp 005h		;05f4   ; donde esta el balon: tiro del 1?
	ret nc			;05f6   ; sale de balon_se_sale si es mayor o igual
	call dentro_a_lo_ancho		;05f7   ; acarreo si esta entre las dos bandas
	jr nc,balon_por_el_fondo		;05fa   ; no: lo mismo, con las lineas de fondo
	ld hl,(08e90h)		;05fc   ; X del balon
	ld (08ecah),hl		;05ff   ; guarda X por donde salio
	ld hl,(08e8eh)		;0602   ; Y del balon
	ld (08ecch),hl		;0605   ; guarda Y por donde salio
	ld a,(08e85h)		;0608   ; donde esta el balon
	cp 001h		;060b   ; donde esta el balon: lo lleva el 1?
	jr z,fuera		;060d   ; si: FUERA, y saca el otro equipo
	cp 002h		;060f   ; donde esta el balon: lo lleva el 2?
	jr z,fuera		;0611   ; si: FUERA, y saca el otro equipo
	ld a,001h		;0613   ; 1, para si se ha salido, y por donde
	ld (08ec8h),a		;0615   ; guarda si se ha salido, y por donde
	xor a			;0618   ; A a cero, para cuenta desde que salio
	ld (08ec9h),a		;0619   ; guarda cuenta desde que salio
	ld (ix+013h),011h		;061c   ; altura: 0x11
	ret			;0620   ; fin de balon_se_sale
balon_por_el_fondo:		; Lo mismo, con las lineas de fondo
	call fuera_por_el_fondo		;0621   ; sin acarreo si se ha salido por el fondo
	ret nc			;0624   ; sale de balon_por_el_fondo si fuera_por_el_fondo vuelve con NC
	ld hl,(08e90h)		;0625   ; X del balon
	ld (08ecah),hl		;0628   ; guarda X por donde salio
	ld hl,(08e8eh)		;062b   ; Y del balon
	ld (08ecch),hl		;062e   ; guarda Y por donde salio
	ld a,(08e85h)		;0631   ; donde esta el balon
	cp 001h		;0634   ; donde esta el balon: lo lleva el 1?
	jr z,aparta_del_fondo		;0636   ; si: el saque, fuera de la pista
	cp 002h		;0638   ; donde esta el balon: lo lleva el 2?
	jr z,aparta_del_fondo		;063a   ; si: el saque, fuera de la pista
	ld a,002h		;063c   ; 2, para si se ha salido, y por donde
	ld (08ec8h),a		;063e   ; guarda si se ha salido, y por donde
	xor a			;0641   ; A a cero, para cuenta desde que salio
	ld (08ec9h),a		;0642   ; guarda cuenta desde que salio
	ld (ix+013h),011h		;0645   ; altura: 0x11
	ret			;0649   ; fin de balon_por_el_fondo
aparta_del_fondo:		; El saque, fuera de la pista
	call campo_izquierdo		;064a   ; acarreo si esta a la izquierda del centro
	jr c,aparta_del_fondo_1		;064d   ; si: adelante, a 0x0654: X del balon
	ld bc,0ffb0h		;064f   ; 80 menos, al sumarlo
	jr aparta_del_fondo_2		;0652   ; adelante, a 0x0657: X del balon
aparta_del_fondo_1:
	ld bc,00050h		;0654   ; 80: para sumarlo
aparta_del_fondo_2:
	ld hl,(08e90h)		;0657   ; X del balon
	add hl,bc			;065a   ; X del balon + 80: para sumarlo
	ld (08e90h),hl		;065b   ; guarda X del balon
	call fuera		;065e   ; FUERA, y saca el otro equipo
	ret			;0661   ; fin de aparta_del_fondo
fuera:		; FUERA, y saca el otro equipo
	call al_borde_de_la_banda		;0662   ; el balon, a la linea de banda
	ld hl,00000h		;0665
	ld (08eb3h),hl		;0668   ; guarda quien lleva el balon
	ld hl,00000h		;066b
	ld (08eb5h),hl		;066e   ; guarda a quien va el pase
	ld b,003h		;0671
	ld a,(08e85h)		;0673   ; donde esta el balon
	cp 001h		;0676   ; donde esta el balon: lo lleva el 1?
	jr z,fuera_1		;0678   ; si: adelante, a 0x0680: en que esta el juego
	cp 003h		;067a   ; donde esta el balon: pase del 1?
	jr z,fuera_1		;067c   ; si: adelante, a 0x0680: en que esta el juego
	ld b,002h		;067e
fuera_1:
	ld a,b			;0680
	ld (08eadh),a		;0681   ; guarda en que esta el juego
	xor a			;0684   ; A a cero, para donde esta el balon
	ld (08e85h),a		;0685   ; guarda donde esta el balon
	ld (08e95h),a		;0688   ; guarda altura del balon
	ld (08f0ah),a		;068b   ; guarda cuenta de espera en el saque
	call azar		;068e   ; un numero al azar en A
	and 003h		;0691   ; numero al azar: solo los bits de 3
	inc a			;0693   ; numero al azar + 1
	inc a			;0694   ; numero al azar + 1
	ld (08eb2h),a		;0695   ; guarda pases que quiere dar antes de tirar
	xor a			;0698   ; A a cero, para pases que lleva el MSX
	ld (08eb1h),a		;0699   ; guarda pases que lleva el MSX
	xor a			;069c   ; A a cero, para si se ha salido, y por donde
	ld (08ec8h),a		;069d   ; guarda si se ha salido, y por donde
	ld hl,01283h		;06a0   ; FUERA
	call pon_aviso		;06a3   ; un cartel
	ret			;06a6   ; fin de fuera
balon_suelto:		; Nadie lo tiene
	ld (ix+003h),000h		;06a7   ; estado, a cero
	xor a			;06ab   ; A a cero, para cuenta de espera en el saque
	ld (08f0ah),a		;06ac   ; guarda cuenta de espera en el saque
	set 5,(ix+000h)		;06af   ; pone la marca: no se pinta
	ld a,(08af3h)		;06b3   ; se deja a medias la vuelta por las fichas
	or a			;06b6   ; se deja a medias la vuelta por las fichas: es cero?
	jr nz,balon_suelto_1		;06b7   ; no: adelante, a 0x06BD: altura, a cero
	res 5,(ix+000h)		;06b9   ; quita la marca: no se pinta
balon_suelto_1:
	ld (ix+013h),000h		;06bd   ; altura, a cero
	call altura_del_balon		;06c1   ; lo que se separa el balon de su sombra
	ret			;06c4   ; fin de balon_suelto
balon_del_1:		; Lo lleva uno del equipo 1
	ld (ix+003h),001h		;06c5   ; estado: 1
sigue_a_quien_lo_lleva:		; El balon, donde este su jugador
	set 5,(ix+000h)		;06c9   ; pone la marca: no se pinta
	ld iy,(08eb3h)		;06cd   ; quien lleva el balon
	ld l,(iy+00eh)		;06d1   ; X
	ld h,(iy+00fh)		;06d4   ; X, byte alto
	ld de,00008h		;06d7   ; 8: para sumarlo
	add hl,de			;06da   ; HL + 8: para sumarlo
	ld (ix+00eh),l		;06db   ; guarda X
	ld (ix+00fh),h		;06de   ; guarda X, byte alto
	ld l,(iy+00ch)		;06e1   ; Y
	ld h,(iy+00dh)		;06e4   ; Y, byte alto
	ld (ix+00ch),l		;06e7   ; guarda Y
	ld (ix+00dh),h		;06ea   ; guarda Y, byte alto
	ld a,(iy+013h)		;06ed   ; altura
	add a,010h		;06f0   ; altura + 0x10
	ld (08e95h),a		;06f2   ; guarda altura del balon
	call altura_del_balon		;06f5   ; lo que se separa el balon de su sombra
	ret			;06f8   ; fin de sigue_a_quien_lo_lleva
balon_del_2:		; Lo lleva uno del equipo 2
	ld (ix+003h),002h		;06f9   ; estado: 2
	jp sigue_a_quien_lo_lleva		;06fd   ; el balon, donde este su jugador
pase_del_1:		; Va de uno a otro del equipo 1
	ld (ix+003h),003h		;0700   ; estado: 3
vuela_el_pase:		; Hacia quien lo recibe, o recto si no hay nadie
	res 5,(ix+000h)		;0704   ; quita la marca: no se pinta
	ld hl,(08eb5h)		;0708   ; a quien va el pase
	ld a,l			;070b   ; a quien va el pase, byte bajo, a A
	or h			;070c   ; a quien va el pase, byte bajo, junto con a quien va el pase, byte alto
	jp nz,vuela_el_pase_2		;070d   ; no: adelante, a 0x0739: ya ha empezado
	bit 3,(ix+001h)		;0710   ; ya ha empezado?
	jr nz,vuela_el_pase_1		;0714   ; si: adelante, a 0x0725: suma la velocidad a la posicion
	set 3,(ix+001h)		;0716   ; pone la marca: ya ha empezado
	ld (ix+013h),010h		;071a   ; altura: 0x10
	call altura_del_balon		;071e   ; lo que se separa el balon de su sombra
	ld (ix+006h),000h		;0721   ; cuenta propia, a cero
vuela_el_pase_1:
	call suma_velocidad		;0725   ; suma la velocidad a la posicion
	call bota		;0728   ; los botes, cada vez mas bajos
	inc (ix+006h)		;072b   ; cuenta propia, uno mas
	ld a,(ix+006h)		;072e   ; cuenta propia
	cp 004h		;0731   ; cuenta propia: 4?
	ret nz			;0733   ; sale de vuela_el_pase si no es igual (cuenta propia)
	ld (ix+01eh),010h		;0734   ; si bota al llegar: 0x10
	ret			;0738   ; fin de vuela_el_pase
vuela_el_pase_2:
	bit 3,(ix+001h)		;0739   ; ya ha empezado?
	jr nz,vuela_el_pase_3		;073d   ; si: adelante, a 0x078C: los botes, cada vez mas bajos
	set 3,(ix+001h)		;073f   ; pone la marca: ya ha empezado
	ld (ix+013h),010h		;0743   ; altura: 0x10
	call altura_del_balon		;0747   ; lo que se separa el balon de su sombra
	ld (ix+01ch),0ffh		;074a   ; cuenta de la recta: 0xFF
	ld (ix+01dh),0ffh		;074e   ; cuenta de la recta, byte alto: 0xFF
	ld iy,(08eb5h)		;0752   ; a quien va el pase
	ld l,(iy+00ch)		;0756   ; Y
	ld h,(iy+00dh)		;0759   ; Y, byte alto
	ld (ix+01ah),l		;075c   ; guarda Y a la que va
	ld (ix+01bh),h		;075f   ; guarda Y a la que va, byte alto
	ld de,(08e8eh)		;0762   ; Y del balon
	or a			;0766   ; sin acarreo, para restar bien
	sbc hl,de		;0767   ; HL - Y del balon
	ld (ix+018h),l		;0769   ; guarda paso en Y
	ld (ix+019h),h		;076c   ; guarda paso en Y, byte alto
	ld l,(iy+00eh)		;076f   ; X
	ld h,(iy+00fh)		;0772   ; X, byte alto
	ld de,00008h		;0775   ; 8: para sumarlo
	add hl,de			;0778   ; HL + 8: para sumarlo
	ld (ix+016h),l		;0779   ; guarda X a la que va
	ld (ix+017h),h		;077c   ; guarda X a la que va, byte alto
	ld de,(08e90h)		;077f   ; X del balon
	or a			;0783   ; sin acarreo, para restar bien
	sbc hl,de		;0784   ; 8: para sumarlo - X del balon
	ld (ix+014h),l		;0786   ; guarda paso en X
	ld (ix+015h),h		;0789   ; guarda paso en X, byte alto
vuela_el_pase_3:
	call bota		;078c   ; los botes, cada vez mas bajos
	call dos_pasos		;078f   ; dos pasos de linea recta
	ret nc			;0792   ; sale de vuela_el_pase si dos_pasos vuelve con NC
	ld a,(ix+013h)		;0793   ; altura
	or a			;0796   ; altura: es cero?
	jr z,vuela_el_pase_4		;0797   ; si: adelante, a 0x079D: cuenta de la recta:
	ld (ix+01eh),010h		;0799   ; si bota al llegar: 0x10
vuela_el_pase_4:
	ld (ix+01ch),0ffh		;079d   ; cuenta de la recta: 0xFF
	ld (ix+01dh),0ffh		;07a1   ; cuenta de la recta, byte alto: 0xFF
	ld l,(ix+01ah)		;07a5   ; Y a la que va
	ld h,(ix+01bh)		;07a8   ; Y a la que va, byte alto
	ld e,(ix+018h)		;07ab   ; paso en Y
	ld d,(ix+019h)		;07ae   ; paso en Y, byte alto
	add hl,de			;07b1   ; HL + DE
	ld (ix+01ah),l		;07b2   ; guarda Y a la que va
	ld (ix+01bh),h		;07b5   ; guarda Y a la que va, byte alto
	ld l,(ix+016h)		;07b8   ; X a la que va
	ld h,(ix+017h)		;07bb   ; X a la que va, byte alto
	ld e,(ix+014h)		;07be   ; paso en X
	ld d,(ix+015h)		;07c1   ; paso en X, byte alto
	add hl,de			;07c4   ; HL + DE
	ld (ix+016h),l		;07c5   ; guarda X a la que va
	ld (ix+017h),h		;07c8   ; guarda X a la que va, byte alto
	call dos_pasos		;07cb   ; dos pasos de linea recta
	ret			;07ce   ; fin de vuela_el_pase
pase_del_2:		; Va de uno a otro del equipo 2
	ld (ix+003h),004h		;07cf   ; estado: 4
	jp vuela_el_pase		;07d3   ; hacia quien lo recibe, o recto si no hay nadie
tiro_del_1:		; Hacia la canasta de la derecha
	ld (ix+003h),005h		;07d6   ; estado: 5
	res 5,(ix+000h)		;07da   ; quita la marca: no se pinta
	ld a,(ix+013h)		;07de   ; altura
	cp 038h		;07e1   ; altura: 0x38?
	jr z,tiro_del_1_1		;07e3   ; si: adelante, a 0x07EA: lo que se separa el balon de su sombra
	add a,008h		;07e5   ; altura + 8
	ld (ix+013h),a		;07e7   ; guarda altura
tiro_del_1_1:
	call altura_del_balon		;07ea   ; lo que se separa el balon de su sombra
	bit 3,(ix+001h)		;07ed   ; ya ha empezado?
	jr nz,tiro_del_1_2		;07f1   ; si: adelante, a 0x07FF: la canasta de la derecha
	set 3,(ix+001h)		;07f3   ; pone la marca: ya ha empezado
	ld (ix+01ch),0ffh		;07f7   ; cuenta de la recta: 0xFF
	ld (ix+01dh),0ffh		;07fb   ; cuenta de la recta, byte alto: 0xFF
tiro_del_1_2:
	ld iy,08dd8h		;07ff   ; la canasta de la derecha
	ld e,(iy+00ch)		;0803   ; Y
	ld d,(iy+00dh)		;0806   ; Y, byte alto
	ld (ix+01ah),e		;0809   ; guarda Y a la que va
	ld (ix+01bh),d		;080c   ; guarda Y a la que va, byte alto
	ld l,(iy+00eh)		;080f   ; X
	ld h,(iy+00fh)		;0812   ; X, byte alto
	push hl			;0815   ; HL pasa a BC
	pop bc			;0816   ; y ya esta en BC
	ld (ix+016h),c		;0817   ; guarda X a la que va
	ld (ix+017h),b		;081a   ; guarda X a la que va, byte alto
	call dos_pasos		;081d   ; dos pasos de linea recta
	ret nc			;0820   ; sale de tiro_del_1 si dos_pasos vuelve con NC
	ld (ix+013h),038h		;0821   ; altura: 0x38
	call altura_del_balon		;0825   ; lo que se separa el balon de su sombra
	ld a,(08eaeh)		;0828   ; si el tiro entra
	or a			;082b   ; si el tiro entra: es cero?
	jr nz,tiro_del_1_3		;082c   ; no: adelante, a 0x083F: cuenta, a cero
	res 3,(ix+001h)		;082e   ; quita la marca: ya ha empezado
	ld (ix+003h),008h		;0832   ; estado: 8
	ld a,001h		;0836   ; en que canal: 1
	ld hl,099f9h		;0838   ; el balon en el aro
	call pon_canal		;083b   ; la partitura HL en el canal A
	ret			;083e   ; fin de tiro_del_1
tiro_del_1_3:
	ld (ix+005h),000h		;083f   ; cuenta, a cero
	ld (ix+003h),00ah		;0843   ; estado: 0x0A
	ld a,001h		;0847   ; en que canal: 1
	ld hl,09a11h		;0849   ; canasta
	call pon_canal		;084c   ; la partitura HL en el canal A
	ret			;084f   ; fin de tiro_del_1
tiro_del_2:		; Hacia la canasta de la izquierda
	ld (ix+003h),006h		;0850   ; estado: 6
	res 5,(ix+000h)		;0854   ; quita la marca: no se pinta
	ld a,(ix+013h)		;0858   ; altura
	cp 038h		;085b   ; altura: 0x38?
	jr z,tiro_del_2_1		;085d   ; si: adelante, a 0x0864: lo que se separa el balon de su sombra
	add a,008h		;085f   ; altura + 8
	ld (ix+013h),a		;0861   ; guarda altura
tiro_del_2_1:
	call altura_del_balon		;0864   ; lo que se separa el balon de su sombra
	bit 3,(ix+001h)		;0867   ; ya ha empezado?
	jr nz,tiro_del_2_2		;086b   ; si: adelante, a 0x0879: la canasta de la izquierda
	set 3,(ix+001h)		;086d   ; pone la marca: ya ha empezado
	ld (ix+01ch),0ffh		;0871   ; cuenta de la recta: 0xFF
	ld (ix+01dh),0ffh		;0875   ; cuenta de la recta, byte alto: 0xFF
tiro_del_2_2:
	ld iy,08db6h		;0879   ; la canasta de la izquierda
	ld e,(iy+00ch)		;087d   ; Y
	ld d,(iy+00dh)		;0880   ; Y, byte alto
	ld (ix+01ah),e		;0883   ; guarda Y a la que va
	ld (ix+01bh),d		;0886   ; guarda Y a la que va, byte alto
	ld l,(iy+00eh)		;0889   ; X
	ld h,(iy+00fh)		;088c   ; X, byte alto
	push hl			;088f   ; HL pasa a BC
	pop bc			;0890   ; y ya esta en BC
	ld (ix+016h),c		;0891   ; guarda X a la que va
	ld (ix+017h),b		;0894   ; guarda X a la que va, byte alto
	call dos_pasos		;0897   ; dos pasos de linea recta
	ret nc			;089a   ; sale de tiro_del_2 si dos_pasos vuelve con NC
	ld (ix+013h),038h		;089b   ; altura: 0x38
	call altura_del_balon		;089f   ; lo que se separa el balon de su sombra
	ld a,(08eaeh)		;08a2   ; si el tiro entra
	or a			;08a5   ; si el tiro entra: es cero?
	jr nz,tiro_del_2_3		;08a6   ; no: adelante, a 0x08B9: cuenta, a cero
	res 3,(ix+001h)		;08a8   ; quita la marca: ya ha empezado
	ld (ix+003h),007h		;08ac   ; estado: 7
	ld a,001h		;08b0   ; en que canal: 1
	ld hl,099f9h		;08b2   ; el balon en el aro
	call pon_canal		;08b5   ; la partitura HL en el canal A
	ret			;08b8   ; fin de tiro_del_2
tiro_del_2_3:
	ld (ix+005h),000h		;08b9   ; cuenta, a cero
	ld (ix+003h),009h		;08bd   ; estado: 9
	ld a,001h		;08c1   ; en que canal: 1
	ld hl,09a11h		;08c3   ; canasta
	call pon_canal		;08c6   ; la partitura HL en el canal A
	ret			;08c9   ; fin de tiro_del_2
rebote_a_la_derecha:		; Cae a un sitio al azar, a la derecha
	ld (ix+003h),007h		;08ca   ; estado: 7
	xor a			;08ce   ; A a cero, para tiros libres que van
	ld (08eb0h),a		;08cf   ; guarda tiros libres que van
	ld a,001h		;08d2   ; 1, para en que esta el juego
	ld (08eadh),a		;08d4   ; guarda en que esta el juego
	ld a,(ix+013h)		;08d7   ; altura
	or a			;08da   ; altura: es cero?
	jr z,rebote_a_la_derecha_1		;08db   ; si: adelante, a 0x08E9: ya ha empezado
	sub 008h		;08dd   ; altura - 8
	ld (ix+013h),a		;08df   ; guarda altura
	or a			;08e2   ; altura: es cero?
	jr nz,rebote_a_la_derecha_1		;08e3   ; no: adelante, a 0x08E9: ya ha empezado
	ld (ix+01fh),010h		;08e5   ; si sigue botando: 0x10
rebote_a_la_derecha_1:
	bit 3,(ix+001h)		;08e9   ; ya ha empezado?
	jr nz,rebote_a_la_derecha_3		;08ed   ; si: adelante, a 0x094C: los botes, cada vez mas bajos
	set 3,(ix+001h)		;08ef   ; pone la marca: ya ha empezado
	call altura_del_balon		;08f3   ; lo que se separa el balon de su sombra
	ld (ix+01ch),0ffh		;08f6   ; cuenta de la recta: 0xFF
	ld (ix+01dh),0ffh		;08fa   ; cuenta de la recta, byte alto: 0xFF
	ld iy,08e82h		;08fe   ; la ficha del balon
	ld l,(iy+00ch)		;0902   ; Y
	ld h,(iy+00dh)		;0905   ; Y, byte alto
	call azar		;0908   ; un numero al azar en A
	and 007h		;090b   ; numero al azar: solo los bits de 7
	sla a		;090d   ; numero al azar: x 2
	sla a		;090f   ; numero al azar: x 2
	sla a		;0911   ; numero al azar: x 2
	ld e,a			;0913   ; numero al azar, a E
	ld d,000h		;0914
	or a			;0916   ; numero al azar: es cero?
	jr z,rebote_a_la_derecha_2		;0917   ; si: adelante, a 0x0926: Y a la que va
	call azar		;0919   ; un numero al azar en A
	bit 0,a		;091c   ; bit 0 de numero al azar?
	jr z,rebote_a_la_derecha_2		;091e   ; no: adelante, a 0x0926: Y a la que va
	ld d,0ffh		;0920
	ld a,e			;0922
	neg		;0923   ; A, con el signo cambiado
	ld e,a			;0925
rebote_a_la_derecha_2:
	add hl,de			;0926   ; HL + DE
	ld (ix+01ah),l		;0927   ; guarda Y a la que va
	ld (ix+01bh),h		;092a   ; guarda Y a la que va, byte alto
	ld l,(iy+00eh)		;092d   ; X
	ld h,(iy+00fh)		;0930   ; X, byte alto
	ld de,00028h		;0933   ; 40: para sumarlo
	add hl,de			;0936   ; HL + 40: para sumarlo
	call azar		;0937   ; un numero al azar en A
	and 007h		;093a   ; numero al azar: solo los bits de 7
	sla a		;093c   ; numero al azar: x 2
	sla a		;093e   ; numero al azar: x 2
	sla a		;0940   ; numero al azar: x 2
	ld e,a			;0942   ; numero al azar, a E
	ld d,000h		;0943   ; D a cero: solo cuenta E
	add hl,de			;0945   ; HL + DE
	ld (ix+016h),l		;0946   ; guarda X a la que va
	ld (ix+017h),h		;0949   ; guarda X a la que va, byte alto
rebote_a_la_derecha_3:
	call bota		;094c   ; los botes, cada vez mas bajos
	call un_paso_en_recta		;094f   ; hacia su destino, en linea recta
	ret nc			;0952   ; sale de rebote_a_la_derecha si un_paso_en_recta vuelve con NC
	ld (ix+003h),000h		;0953   ; estado, a cero
	ret			;0957   ; fin de rebote_a_la_derecha
rebote_a_la_izquierda:		; Cae a un sitio al azar, a la izquierda
	ld (ix+003h),008h		;0958   ; estado: 8
	xor a			;095c   ; A a cero, para tiros libres que van
	ld (08eb0h),a		;095d   ; guarda tiros libres que van
	ld a,001h		;0960   ; 1, para en que esta el juego
	ld (08eadh),a		;0962   ; guarda en que esta el juego
	ld a,(ix+013h)		;0965   ; altura
	or a			;0968   ; altura: es cero?
	jr z,rebote_a_la_izquierda_1		;0969   ; si: adelante, a 0x0977: ya ha empezado
	sub 008h		;096b   ; altura - 8
	ld (ix+013h),a		;096d   ; guarda altura
	or a			;0970   ; altura: es cero?
	jr nz,rebote_a_la_izquierda_1		;0971   ; no: adelante, a 0x0977: ya ha empezado
	ld (ix+01fh),010h		;0973   ; si sigue botando: 0x10
rebote_a_la_izquierda_1:
	bit 3,(ix+001h)		;0977   ; ya ha empezado?
	jr nz,rebote_a_la_izquierda_4		;097b   ; si: adelante, a 0x09E2: los botes, cada vez mas bajos
	set 3,(ix+001h)		;097d   ; pone la marca: ya ha empezado
	call altura_del_balon		;0981   ; lo que se separa el balon de su sombra
	ld (ix+01ch),0ffh		;0984   ; cuenta de la recta: 0xFF
	ld (ix+01dh),0ffh		;0988   ; cuenta de la recta, byte alto: 0xFF
	ld iy,08e82h		;098c   ; la ficha del balon
	ld l,(iy+00ch)		;0990   ; Y
	ld h,(iy+00dh)		;0993   ; Y, byte alto
	call azar		;0996   ; un numero al azar en A
	and 007h		;0999   ; numero al azar: solo los bits de 7
	sla a		;099b   ; numero al azar: x 2
	sla a		;099d   ; numero al azar: x 2
	sla a		;099f   ; numero al azar: x 2
	ld e,a			;09a1   ; numero al azar, a E
	ld d,000h		;09a2
	or a			;09a4   ; numero al azar: es cero?
	jr z,rebote_a_la_izquierda_2		;09a5   ; si: adelante, a 0x09B4: Y a la que va
	call azar		;09a7   ; un numero al azar en A
	bit 0,a		;09aa   ; bit 0 de numero al azar?
	jr z,rebote_a_la_izquierda_2		;09ac   ; no: adelante, a 0x09B4: Y a la que va
	ld d,0ffh		;09ae
	ld a,e			;09b0
	neg		;09b1   ; A, con el signo cambiado
	ld e,a			;09b3
rebote_a_la_izquierda_2:
	add hl,de			;09b4   ; HL + DE
	ld (ix+01ah),l		;09b5   ; guarda Y a la que va
	ld (ix+01bh),h		;09b8   ; guarda Y a la que va, byte alto
	ld l,(iy+00eh)		;09bb   ; X
	ld h,(iy+00fh)		;09be   ; X, byte alto
	ld de,0ffd8h		;09c1   ; 40 menos, al sumarlo
	add hl,de			;09c4   ; HL + 40 menos, al sumarlo
	call azar		;09c5   ; un numero al azar en A
	ld de,00000h		;09c8
	and 007h		;09cb   ; numero al azar: solo los bits de 7
	sla a		;09cd   ; numero al azar: x 2
	sla a		;09cf   ; numero al azar: x 2
	sla a		;09d1   ; numero al azar: x 2
	neg		;09d3   ; numero al azar, con el signo cambiado
	or a			;09d5   ; numero al azar: es cero?
	jr z,rebote_a_la_izquierda_3		;09d6   ; si: adelante, a 0x09DB: X a la que va
	ld e,a			;09d8   ; numero al azar, a E
	ld d,0ffh		;09d9
rebote_a_la_izquierda_3:
	add hl,de			;09db   ; HL + DE
	ld (ix+016h),l		;09dc   ; guarda X a la que va
	ld (ix+017h),h		;09df   ; guarda X a la que va, byte alto
rebote_a_la_izquierda_4:
	call bota		;09e2   ; los botes, cada vez mas bajos
	call un_paso_en_recta		;09e5   ; hacia su destino, en linea recta
	ret nc			;09e8   ; sale de rebote_a_la_izquierda si un_paso_en_recta vuelve con NC
	ld (ix+003h),000h		;09e9   ; estado, a cero
	ret			;09ed   ; fin de rebote_a_la_izquierda
entra_a_la_izquierda:		; Canasta del equipo 2: los puntos, y a sacar
	ld (ix+003h),009h		;09ee   ; estado: 9
	xor a			;09f2   ; A a cero, para cuenta de espera en el saque
	ld (08f0ah),a		;09f3   ; guarda cuenta de espera en el saque
	ld a,(ix+005h)		;09f6   ; cuenta
	or a			;09f9   ; cuenta: es cero?
	jr nz,entra_a_la_izquierda_1		;09fa   ; no: adelante, a 0x0A06: cuenta propia
	ld a,(08c3ch)		;09fc   ; quien lleva el equipo 2
	call suma_puntos		;09ff   ; en el marcador de quien los ha metido
	ld (ix+006h),010h		;0a02   ; cuenta propia: 0x10
entra_a_la_izquierda_1:
	ld a,(ix+006h)		;0a06   ; cuenta propia
	cp 010h		;0a09   ; cuenta propia: 0x10?
	jr c,entra_a_la_izquierda_3		;0a0b   ; si: adelante, a 0x0A3B: cuenta propia
	inc (ix+005h)		;0a0d   ; cuenta, uno mas
	call azar		;0a10   ; un numero al azar en A
	and 007h		;0a13   ; numero al azar: solo los bits de 7
	inc a			;0a15   ; numero al azar + 1
	ld (08eb2h),a		;0a16   ; guarda pases que quiere dar antes de tirar
	xor a			;0a19   ; A a cero, para pases que lleva el MSX
	ld (08eb1h),a		;0a1a   ; guarda pases que lleva el MSX
	res 5,(ix+000h)		;0a1d   ; quita la marca: no se pinta
	ld a,(ix+005h)		;0a21   ; cuenta
	cp 004h		;0a24   ; cuenta: 4?
	jr nc,entra_a_la_izquierda_2		;0a26   ; no: adelante, a 0x0A2C: altura
	set 5,(ix+000h)		;0a28   ; pone la marca: no se pinta
entra_a_la_izquierda_2:
	ld a,(ix+013h)		;0a2c   ; altura
	or a			;0a2f   ; altura: es cero?
	jr z,entra_a_la_izquierda_3		;0a30   ; si: adelante, a 0x0A3B: cuenta propia
	sub 008h		;0a32   ; altura - 8
	ld (ix+013h),a		;0a34   ; guarda altura
	call altura_del_balon		;0a37   ; lo que se separa el balon de su sombra
	ret			;0a3a   ; fin de entra_a_la_izquierda
entra_a_la_izquierda_3:
	ld a,(ix+006h)		;0a3b   ; cuenta propia
	or a			;0a3e   ; cuenta propia: es cero?
	jr z,entra_a_la_izquierda_5		;0a3f   ; si: adelante, a 0x0A5F: estado, a cero
	ld a,(ix+013h)		;0a41   ; altura
	or a			;0a44   ; altura: es cero?
	jr z,entra_a_la_izquierda_4		;0a45   ; si: adelante, a 0x0A4F: cuenta propia, uno menos
	xor a			;0a47   ; A a cero, para altura
	ld (ix+013h),a		;0a48   ; guarda altura
	call altura_del_balon		;0a4b   ; lo que se separa el balon de su sombra
	ret			;0a4e   ; fin de entra_a_la_izquierda
entra_a_la_izquierda_4:
	dec (ix+006h)		;0a4f   ; cuenta propia, uno menos
	dec (ix+006h)		;0a52   ; cuenta propia, uno menos
	ld a,(ix+006h)		;0a55   ; cuenta propia
	ld (ix+013h),a		;0a58   ; guarda altura
	call altura_del_balon		;0a5b   ; lo que se separa el balon de su sombra
	ret			;0a5e   ; fin de entra_a_la_izquierda
entra_a_la_izquierda_5:
	ld (ix+003h),000h		;0a5f   ; estado, a cero
	ld (ix+013h),000h		;0a63   ; altura, a cero
	ld a,(08eadh)		;0a67   ; en que esta el juego
	cp 007h		;0a6a   ; en que esta el juego: tiros libres del 2?
	jr z,entra_a_la_izquierda_7		;0a6c   ; si: adelante, a 0x0A84: tiros libres que van
entra_a_la_izquierda_6:
	ld a,004h		;0a6e   ; 4, para en que esta el juego
	ld (08eadh),a		;0a70   ; guarda en que esta el juego
	xor a			;0a73   ; A a cero, para tiros libres que van
	ld (08eb0h),a		;0a74   ; guarda tiros libres que van
	ld hl,l03a0h		;0a77
	ld (08e90h),hl		;0a7a   ; guarda X del balon
	ld hl,00160h		;0a7d
	ld (08e8eh),hl		;0a80   ; guarda Y del balon
	ret			;0a83   ; fin de entra_a_la_izquierda
entra_a_la_izquierda_7:
	ld a,(08eb0h)		;0a84   ; tiros libres que van
	cp 002h		;0a87   ; tiros libres que van: 2?
	jr nc,entra_a_la_izquierda_6		;0a89   ; no: atras, a 0x0A6E: en que esta el juego
	xor a			;0a8b   ; A a cero, para 0x0400 o 0x0518 de X
	call balon_al_tiro_libre		;0a8c   ; 0x0400 o 0x0518 de X
	ret			;0a8f   ; fin de entra_a_la_izquierda
entra_a_la_derecha:		; Canasta del equipo 1: los puntos, y a sacar
	ld (ix+003h),00ah		;0a90   ; estado: 0x0A
	xor a			;0a94   ; A a cero, para cuenta de espera en el saque
	ld (08f0ah),a		;0a95   ; guarda cuenta de espera en el saque
	ld a,(ix+005h)		;0a98   ; cuenta
	or a			;0a9b   ; cuenta: es cero?
	jr nz,entra_a_la_derecha_1		;0a9c   ; no: adelante, a 0x0AA8: cuenta propia
	ld a,(08c3bh)		;0a9e   ; quien lleva el equipo 1
	call suma_puntos		;0aa1   ; en el marcador de quien los ha metido
	ld (ix+006h),010h		;0aa4   ; cuenta propia: 0x10
entra_a_la_derecha_1:
	ld a,(ix+006h)		;0aa8   ; cuenta propia
	cp 010h		;0aab   ; cuenta propia: 0x10?
	jr c,entra_a_la_derecha_3		;0aad   ; si: adelante, a 0x0ADD: cuenta propia
	inc (ix+005h)		;0aaf   ; cuenta, uno mas
	call azar		;0ab2   ; un numero al azar en A
	and 007h		;0ab5   ; numero al azar: solo los bits de 7
	inc a			;0ab7   ; numero al azar + 1
	ld (08eb2h),a		;0ab8   ; guarda pases que quiere dar antes de tirar
	xor a			;0abb   ; A a cero, para pases que lleva el MSX
	ld (08eb1h),a		;0abc   ; guarda pases que lleva el MSX
	res 5,(ix+000h)		;0abf   ; quita la marca: no se pinta
	ld a,(ix+005h)		;0ac3   ; cuenta
	cp 004h		;0ac6   ; cuenta: 4?
	jr nc,entra_a_la_derecha_2		;0ac8   ; no: adelante, a 0x0ACE: altura
	set 5,(ix+000h)		;0aca   ; pone la marca: no se pinta
entra_a_la_derecha_2:
	ld a,(ix+013h)		;0ace   ; altura
	or a			;0ad1   ; altura: es cero?
	jr z,entra_a_la_derecha_3		;0ad2   ; si: adelante, a 0x0ADD: cuenta propia
	sub 008h		;0ad4   ; altura - 8
	ld (ix+013h),a		;0ad6   ; guarda altura
	call altura_del_balon		;0ad9   ; lo que se separa el balon de su sombra
	ret			;0adc   ; fin de entra_a_la_derecha
entra_a_la_derecha_3:
	ld a,(ix+006h)		;0add   ; cuenta propia
	or a			;0ae0   ; cuenta propia: es cero?
	jr z,entra_a_la_derecha_5		;0ae1   ; si: adelante, a 0x0B01: estado, a cero
	ld a,(ix+013h)		;0ae3   ; altura
	or a			;0ae6   ; altura: es cero?
	jr z,entra_a_la_derecha_4		;0ae7   ; si: adelante, a 0x0AF1: cuenta propia, uno menos
	xor a			;0ae9   ; A a cero, para altura
	ld (ix+013h),a		;0aea   ; guarda altura
	call altura_del_balon		;0aed   ; lo que se separa el balon de su sombra
	ret			;0af0   ; fin de entra_a_la_derecha
entra_a_la_derecha_4:
	dec (ix+006h)		;0af1   ; cuenta propia, uno menos
	dec (ix+006h)		;0af4   ; cuenta propia, uno menos
	ld a,(ix+006h)		;0af7   ; cuenta propia
	ld (ix+013h),a		;0afa   ; guarda altura
	call altura_del_balon		;0afd   ; lo que se separa el balon de su sombra
	ret			;0b00   ; fin de entra_a_la_derecha
entra_a_la_derecha_5:
	ld (ix+003h),000h		;0b01   ; estado, a cero
	ld (ix+013h),000h		;0b05   ; altura, a cero
	ld a,(08eadh)		;0b09   ; en que esta el juego
	cp 006h		;0b0c   ; en que esta el juego: tiros libres del 1?
	jr z,ventana_al_principio_1		;0b0e   ; si: adelante, a 0x0B26: tiros libres que van
entra_a_la_derecha_6:
	ld a,005h		;0b10   ; 5, para en que esta el juego
	ld (08eadh),a		;0b12   ; guarda en que esta el juego
	xor a			;0b15   ; A a cero, para tiros libres que van
	ld (08eb0h),a		;0b16   ; guarda tiros libres que van
	ld hl,00578h		;0b19
	ld (08e90h),hl		;0b1c   ; guarda X del balon
ventana_al_principio:		; La ventana, al principio del nivel
	ld hl,00160h		;0b1f
	ld (08e8eh),hl		;0b22   ; guarda Y del balon
	ret			;0b25   ; fin de ventana_al_principio
ventana_al_principio_1:
	ld a,(08eb0h)		;0b26   ; tiros libres que van
	cp 002h		;0b29   ; tiros libres que van: 2?
	jr nc,entra_a_la_derecha_6		;0b2b   ; no: atras, a 0x0B10: en que esta el juego
	ld a,005h		;0b2d
	call balon_al_tiro_libre		;0b2f   ; 0x0400 o 0x0518 de X
	ret			;0b32   ; fin de ventana_al_principio
salto_entre_dos:		; El balon sube y baja en el centro
	ld (ix+003h),00bh		;0b33   ; estado: 0x0B
	res 5,(ix+000h)		;0b37   ; quita la marca: no se pinta
	ld a,(08eadh)		;0b3b   ; en que esta el juego
	or a			;0b3e   ; en que esta el juego: es cero?
	jr nz,salto_entre_dos_1		;0b3f   ; no: adelante, a 0x0B59: que hace
	ld (ix+013h),000h		;0b41   ; altura, a cero
	ld (ix+007h),000h		;0b45   ; que hace, a cero
	ld hl,00160h		;0b49
	ld (08e8eh),hl		;0b4c   ; guarda Y del balon
	ld hl,00490h		;0b4f
	ld (08e90h),hl		;0b52   ; guarda X del balon
	call altura_del_balon		;0b55   ; lo que se separa el balon de su sombra
	ret			;0b58   ; fin de salto_entre_dos
salto_entre_dos_1:
	ld a,(ix+007h)		;0b59   ; que hace
	or a			;0b5c   ; que hace: es cero?
	jr nz,salto_entre_dos_2		;0b5d   ; no: adelante, a 0x0B77: altura
	ld (ix+007h),0ffh		;0b5f   ; que hace: 0xFF
	ld a,(ix+013h)		;0b63   ; altura
	cp 028h		;0b66   ; altura: 0x28?
	jp nc,altura_del_balon		;0b68   ; no: lo que se separa el balon de su sombra
	add a,008h		;0b6b   ; altura + 8
	ld (ix+013h),a		;0b6d   ; guarda altura
	ld (ix+007h),000h		;0b70   ; que hace, a cero
	jp altura_del_balon		;0b74   ; lo que se separa el balon de su sombra
salto_entre_dos_2:
	ld a,(ix+013h)		;0b77   ; altura
	or a			;0b7a   ; altura: es cero?
	jr z,salto_entre_dos_3		;0b7b   ; si: adelante, a 0x0B8D: los botes, cada vez mas bajos
	sub 008h		;0b7d   ; altura - 8
	ld (ix+013h),a		;0b7f   ; guarda altura
	or a			;0b82   ; altura: es cero?
	jp nz,altura_del_balon		;0b83   ; no: lo que se separa el balon de su sombra
	ld (ix+01fh),010h		;0b86   ; si sigue botando: 0x10
	jp bota		;0b8a   ; los botes, cada vez mas bajos
salto_entre_dos_3:
	call bota		;0b8d   ; los botes, cada vez mas bajos
	ld a,(ix+01fh)		;0b90   ; si sigue botando
	or a			;0b93   ; si sigue botando: es cero?
	ret nz			;0b94   ; sale de salto_entre_dos si no es cero: si sigue botando
	ld (ix+003h),000h		;0b95   ; estado, a cero
	ret			;0b99   ; fin de salto_entre_dos
bota:		; Los botes, cada vez mas bajos
	ld a,(08ea0h)		;0b9a   ; lo que le falta por caer
	or a			;0b9d   ; lo que le falta por caer: es cero?
	jr z,bota_1		;0b9e   ; si: adelante, a 0x0BB1: lo que sube en el bote
	sub 008h		;0ba0   ; lo que le falta por caer - 8
	ld (08ea0h),a		;0ba2   ; guarda lo que le falta por caer
	or a			;0ba5   ; lo que le falta por caer: es cero?
	jr nz,altura_del_balon_1		;0ba6   ; no: adelante, a 0x0BDB: la altura del balon, en su figura
	ld a,010h		;0ba8   ; 0x10, para lo que sube en el bote
	ld (08ea1h),a		;0baa   ; guarda lo que sube en el bote
	xor a			;0bad   ; A a cero, para altura del balon
	ld (08e95h),a		;0bae   ; guarda altura del balon
bota_1:
	ld a,(08ea1h)		;0bb1   ; lo que sube en el bote
	or a			;0bb4   ; lo que sube en el bote: es cero?
	jr z,altura_del_balon		;0bb5   ; si: lo que se separa el balon de su sombra
	ld a,(08ea2h)		;0bb7   ; si ahora sube o baja
	inc a			;0bba   ; si ahora sube o baja + 1
	ld (08ea2h),a		;0bbb   ; guarda si ahora sube o baja
	bit 0,a		;0bbe   ; bit 0 de si ahora sube o baja?
	jr z,bota_2		;0bc0   ; no: adelante, a 0x0BCD
	ld a,(08ea1h)		;0bc2   ; lo que sube en el bote
	dec a			;0bc5   ; lo que sube en el bote - 1
	dec a			;0bc6   ; lo que sube en el bote - 1
	ld (08ea1h),a		;0bc7   ; guarda lo que sube en el bote
	jp altura_del_balon_1		;0bca   ; adelante, a 0x0BDB: la altura del balon, en su figura
bota_2:
	xor a			;0bcd   ; A a cero, y sin acarreo
	jp altura_del_balon_1		;0bce   ; adelante, a 0x0BDB: la altura del balon, en su figura
altura_del_balon:		; Lo que se separa el balon de su sombra
	xor a			;0bd1   ; A a cero, para lo que le falta por caer
	ld (08ea0h),a		;0bd2   ; guarda lo que le falta por caer
	ld (08ea1h),a		;0bd5   ; guarda lo que sube en el bote
	ld a,(08e95h)		;0bd8   ; altura del balon
altura_del_balon_1:
	add a,008h		;0bdb   ; altura del balon + 8
	neg		;0bdd   ; altura del balon, con el signo cambiado
	ld (03754h),a		;0bdf   ; guarda la altura del balon, en su figura
	ret			;0be2   ; fin de altura_del_balon

; ----------------------------------------------------------------------
; DATOS medidas_por_tipo: Alto y ancho, para chocar, de los quince tipos
;   0x0be3..0x0c01  (30 bytes)
DATA_medidas_por_tipo:
	defb 000h,018h,000h,018h,000h,018h,000h,018h,000h,018h,000h,018h,000h,018h,000h,018h	; 0be3  ................
	defb 000h,018h,000h,018h,000h,008h,000h,010h,000h,010h,000h,018h,000h,000h	; 0bf3  ..............

; ----------------------------------------------------------------------
; DATOS ficha_del_balon: Tipo, Y y X
;   0x0c01..0x0c06  (5 bytes)
DATA_ficha_del_balon:
	defb 00ah,060h,001h,090h,004h	; 0c01

; ----------------------------------------------------------------------
; DATOS fichas_del_partido: Los diez jugadores, las dos canastas, el reloj y
;   las dos marcas: tipo, Y y X
;   0x0c06..0x0c53  (77 bytes)
DATA_fichas_del_partido:
	defb 000h,090h,001h,060h,003h,001h,0a8h,001h,050h,003h,002h,0b8h,001h,070h,003h,003h	; 0c06  ...`....P....p..
	defb 0c0h,001h,090h,003h,004h,0c0h,001h,0c0h,003h,005h,078h,001h,0a8h,005h,006h,090h	; 0c16  ..........x.....
	defb 001h,0b0h,005h,007h,0b0h,001h,0b0h,005h,008h,0c0h,001h,088h,005h,009h,0c0h,001h	; 0c26  ................
	defb 060h,005h,00bh,060h,001h,0b8h,003h,00ch,060h,001h,060h,005h,00dh,010h,001h,090h	; 0c36  `..`....`.`.....
	defb 004h,00eh,010h,001h,090h,004h,00fh,010h,001h,090h,004h,0ffh,0ffh	; 0c46  .............

; ----------------------------------------------------------------------
; DATOS animaciones: Cuadros por postura, primera y ultima; de tres en tres, a
;   la derecha y a la izquierda
;   0x0c53..0x0c6b  (24 bytes)
DATA_animaciones:
	defb 000h,008h,00bh,000h,00ch,00fh,000h,000h,003h,000h,004h,007h,000h,001h,001h,000h	; 0c53  ................
	defb 005h,005h,000h,024h,027h,000h,028h,02bh	; 0c63  ...$'.(+

; ----------------------------------------------------------------------
; DATOS sitios_del_salto: Donde empieza cada uno: Y y X
;   0x0c6b..0x0c93  (40 bytes)
DATA_sitios_del_salto:
	defb 038h,001h,070h,004h,050h,001h,068h,004h,078h,001h,068h,004h,090h,001h,070h,004h	; 0c6b  8.p.P.h.x.h...p.
	defb 060h,001h,078h,004h,038h,001h,098h,004h,050h,001h,0a0h,004h,078h,001h,0a0h,004h	; 0c7b  `.x.8...P...x...
	defb 090h,001h,098h,004h,060h,001h,098h,004h	; 0c8b  ....`...

; ----------------------------------------------------------------------
; DATOS pasos_por_rumbo: Lo que se mueve en cada una de las ocho direcciones
;   0x0c93..0x0cb3  (32 bytes)
DATA_pasos_por_rumbo:
	defb 0f8h,0ffh,000h,000h,0f8h,0ffh,0f8h,0ffh,000h,000h,0f8h,0ffh,008h,000h,0f8h,0ffh	; 0c93  ................
	defb 008h,000h,000h,000h,008h,000h,008h,000h,000h,000h,008h,000h,0f8h,0ffh,008h,000h	; 0ca3  ................

; ----------------------------------------------------------------------
; DATOS suelto_parejas: Dos listas que no mira nadie
;   0x0cb3..0x0ccb  (24 bytes)
DATA_suelto_parejas:
	defb 000h,000h,000h,000h,002h,001h,003h,000h,004h,006h,007h,005h,000h,004h,006h,007h	; 0cb3  ................
	defb 005h,000h,004h,002h,001h,003h,000h,004h	; 0cc3  ........

; ----------------------------------------------------------------------
; DATOS a_quien_marca: La ficha del que le toca a cada uno
;   0x0ccb..0x0cf3  (40 bytes)
DATA_a_quien_marca:
	defb 00ch,08dh,000h,000h,02eh,08dh,000h,000h,050h,08dh,000h,000h,072h,08dh,000h,000h	; 0ccb  ........P...r...
	defb 094h,08dh,000h,000h,062h,08ch,000h,000h,084h,08ch,000h,000h,0a6h,08ch,000h,000h	; 0cdb  ....b...........
	defb 0c8h,08ch,000h,000h,0eah,08ch,000h,000h	; 0ceb  ........

; ----------------------------------------------------------------------
; DATOS posturas_primera: Las posturas de cada jugador en la primera parte
;   0x0cf3..0x0d07  (20 bytes)
DATA_posturas_primera:
	defb 0eah,07fh,0eah,07fh,0eah,07fh,0eah,07fh,0eah,07fh,0eah,07fh,0eah,07fh,0eah,07fh	; 0cf3  ................
	defb 0eah,07fh,0eah,07fh	; 0d03

; ----------------------------------------------------------------------
; DATOS posturas_segunda: Y en la segunda: son las mismas
;   0x0d07..0x0d1b  (20 bytes)
DATA_posturas_segunda:
	defb 0eah,07fh,0eah,07fh,0eah,07fh,0eah,07fh,0eah,07fh,0eah,07fh,0eah,07fh,0eah,07fh	; 0d07  ................
	defb 0eah,07fh,0eah,07fh	; 0d17

; ----------------------------------------------------------------------
; DATOS sitios_de_salida: Donde espera cada uno en su campo
;   0x0d1b..0x0d43  (40 bytes)
DATA_sitios_de_salida:
	defb 068h,001h,0a0h,004h,028h,001h,0b8h,004h,070h,001h,0b0h,004h,020h,001h,0d8h,004h	; 0d1b  h...(...p... ...
	defb 0a0h,001h,0e0h,004h,068h,001h,068h,004h,028h,001h,050h,004h,070h,001h,058h,004h	; 0d2b  ....h.h.(.P.p.X.
	defb 020h,001h,030h,004h,0a0h,001h,028h,004h	; 0d3b   .0...(.

; ----------------------------------------------------------------------
; DATOS sitios_de_ataque: Los ocho sitios de cada uno de los cinco, en ataque
;   0x0d43..0x0de3  (160 bytes)
DATA_sitios_de_ataque:
	defb 058h,001h,0b0h,004h,068h,001h,0a8h,004h,058h,001h,0d8h,004h,060h,001h,000h,005h	; 0d43  X...h...X...`...
	defb 058h,001h,050h,005h,058h,001h,0b0h,004h,068h,001h,0a8h,004h,058h,001h,0d8h,004h	; 0d53  X.P.X...h...X...
	defb 020h,001h,0a0h,004h,040h,001h,0a8h,004h,048h,001h,0e8h,004h,030h,001h,0d0h,004h	; 0d63   ...@...H...0...
	defb 060h,001h,030h,005h,020h,001h,0a0h,004h,040h,001h,0a8h,004h,048h,001h,0e8h,004h	; 0d73  `.0. ...@...H...
	defb 078h,001h,0a8h,004h,098h,001h,0a0h,004h,090h,001h,0d8h,004h,078h,001h,0e8h,004h	; 0d83  x...........x...
	defb 090h,001h,050h,005h,078h,001h,0a8h,004h,098h,001h,0a0h,004h,090h,001h,0d8h,004h	; 0d93  ..P.x...........
	defb 040h,001h,040h,005h,020h,001h,030h,005h,020h,001h,000h,005h,048h,001h,010h,005h	; 0da3  @.@. .0. ...H...
	defb 060h,001h,050h,005h,040h,001h,040h,005h,020h,001h,030h,005h,020h,001h,000h,005h	; 0db3  `.P.@.@. .0. ...
	defb 098h,001h,068h,005h,098h,001h,010h,005h,080h,001h,020h,005h,078h,001h,060h,005h	; 0dc3  ..h....... .x.`.
	defb 068h,001h,058h,005h,098h,001h,068h,005h,098h,001h,010h,005h,080h,001h,020h,005h	; 0dd3  h.X...h....... .

; ----------------------------------------------------------------------
; DATOS lineas_de_tres: Hasta donde llegan, en los dos campos
;   0x0de3..0x0def  (12 bytes)
DATA_lineas_de_tres:
	defb 0d0h,004h,038h,001h,088h,001h,048h,004h,038h,001h,088h,001h	; 0de3  ..8...H.8...

; ----------------------------------------------------------------------
; DATOS linea_de_fondo: La X del borde, segun la Y: la pista esta en
;   perspectiva
;   0x0def..0x0e13  (36 bytes)
DATA_linea_de_fondo:
	defb 050h,005h,050h,005h,058h,005h,058h,005h,060h,005h,060h,005h,060h,005h,068h,005h	; 0def  P.P.X.X.`.`.`.h.
	defb 068h,005h,070h,005h,070h,005h,078h,005h,078h,005h,080h,005h,080h,005h,088h,005h	; 0dff  h.p.p.x.x.......
	defb 088h,005h,088h,005h	; 0e0f

; ----------------------------------------------------------------------
; DATOS libre_ataca_1: Tiro libre del equipo 1: sus cinco sitios
;   0x0e13..0x0e27  (20 bytes)
DATA_libre_ataca_1:
	defb 060h,001h,000h,005h,040h,001h,0e0h,004h,090h,001h,000h,005h,050h,001h,030h,005h	; 0e13  `...@.......P.0.
	defb 078h,001h,040h,005h	; 0e23

; ----------------------------------------------------------------------
; DATOS libre_defiende_2: Tiro libre del equipo 1: los cinco del otro
;   0x0e27..0x0e3b  (20 bytes)
DATA_libre_defiende_2:
	defb 068h,001h,0d8h,004h,050h,001h,018h,005h,078h,001h,028h,005h,050h,001h,048h,005h	; 0e27  h...P...x.(.P.H.
	defb 078h,001h,058h,005h	; 0e37

; ----------------------------------------------------------------------
; DATOS libre_defiende_1: Tiro libre del equipo 2: los cinco del equipo 1
;   0x0e3b..0x0e4f  (20 bytes)
DATA_libre_defiende_1:
	defb 068h,001h,030h,004h,050h,001h,0f0h,003h,078h,001h,0e0h,003h,050h,001h,0c0h,003h	; 0e3b  h.0.P...x...P...
	defb 078h,001h,0b0h,003h	; 0e4b

; ----------------------------------------------------------------------
; DATOS libre_ataca_2: Tiro libre del equipo 2: sus cinco sitios
;   0x0e4f..0x0e63  (20 bytes)
DATA_libre_ataca_2:
	defb 060h,001h,008h,004h,040h,001h,028h,004h,090h,001h,008h,004h,050h,001h,0d8h,003h	; 0e4f  `...@.(.....P...
	defb 078h,001h,0c8h,003h	; 0e5f

; ----------------------------------------------------------------------
; DATOS fondo_ataca_1: Saque de fondo del equipo 1: sus cinco sitios
;   0x0e63..0x0e77  (20 bytes)
DATA_fondo_ataca_1:
	defb 058h,001h,040h,004h,040h,001h,0f8h,003h,078h,001h,008h,004h,028h,001h,070h,004h	; 0e63  X.@.@...x...(.p.
	defb 090h,001h,060h,004h	; 0e73

; ----------------------------------------------------------------------
; DATOS fondo_defiende_2: Saque de fondo del equipo 1: los del otro
;   0x0e77..0x0e8b  (20 bytes)
DATA_fondo_defiende_2:
	defb 058h,001h,060h,004h,038h,001h,088h,004h,080h,001h,098h,004h,020h,001h,0c8h,004h	; 0e77  X.`.8....... ...
	defb 090h,001h,000h,005h	; 0e87

; ----------------------------------------------------------------------
; DATOS fondo_ataca_2: Saque de fondo del equipo 2: sus cinco sitios
;   0x0e8b..0x0e9f  (20 bytes)
DATA_fondo_ataca_2:
	defb 058h,001h,0e0h,004h,040h,001h,028h,005h,078h,001h,018h,005h,028h,001h,0b0h,004h	; 0e8b  X...@.(.x...(...
	defb 090h,001h,0c0h,004h	; 0e9b

; ----------------------------------------------------------------------
; DATOS fondo_defiende_1: Saque de fondo del equipo 2: los del otro
;   0x0e9f..0x0eb3  (20 bytes)
DATA_fondo_defiende_1:
	defb 058h,001h,0c0h,004h,038h,001h,098h,004h,080h,001h,088h,004h,020h,001h,058h,004h	; 0e9f  X...8....... .X.
	defb 090h,001h,028h,004h	; 0eaf

; ----------------------------------------------------------------------
; DATOS banda_ataca_a: Saque de la banda de arriba, a la izquierda: quien saca
;   0x0eb3..0x0ec7  (20 bytes)
DATA_banda_ataca_a:
	defb 048h,001h,030h,004h,040h,001h,0e0h,003h,038h,001h,058h,004h,028h,001h,000h,004h	; 0eb3  H.0.@...8.X.(...
	defb 020h,001h,080h,004h	; 0ec3

; ----------------------------------------------------------------------
; DATOS banda_defiende_a: Los que defienden
;   0x0ec7..0x0edb  (20 bytes)
DATA_banda_defiende_a:
	defb 058h,001h,010h,004h,060h,001h,0d8h,003h,058h,001h,058h,004h,040h,001h,080h,004h	; 0ec7  X...`...X.X.@...
	defb 028h,001h,0e0h,003h	; 0ed7

; ----------------------------------------------------------------------
; DATOS banda_ataca_b: Saque de la banda de arriba, a la derecha: quien saca
;   0x0edb..0x0eef  (20 bytes)
DATA_banda_ataca_b:
	defb 048h,001h,0f8h,004h,040h,001h,0a8h,004h,028h,001h,0d0h,004h,020h,001h,028h,005h	; 0edb  H...@...(... .(.
	defb 038h,001h,048h,005h	; 0eeb

; ----------------------------------------------------------------------
; DATOS banda_defiende_b: Los que defienden
;   0x0eef..0x0f03  (20 bytes)
DATA_banda_defiende_b:
	defb 058h,001h,040h,005h,040h,001h,028h,005h,060h,001h,010h,005h,050h,001h,0c8h,004h	; 0eef  X.@.@.(.`...P...
	defb 028h,001h,0a0h,004h	; 0eff

; ----------------------------------------------------------------------
; DATOS banda_ataca_c: Saque de la banda de abajo, a la izquierda: quien saca
;   0x0f03..0x0f17  (20 bytes)
DATA_banda_ataca_c:
	defb 078h,001h,0c0h,003h,098h,001h,0f0h,003h,070h,001h,028h,004h,088h,001h,050h,004h	; 0f03  x.......p.(...P.
	defb 098h,001h,078h,004h	; 0f13

; ----------------------------------------------------------------------
; DATOS banda_defiende_c: Los que defienden
;   0x0f17..0x0f2b  (20 bytes)
DATA_banda_defiende_c:
	defb 068h,001h,0d8h,003h,080h,001h,000h,004h,060h,001h,010h,004h,068h,001h,048h,004h	; 0f17  h.......`...h.H.
	defb 078h,001h,070h,004h	; 0f27

; ----------------------------------------------------------------------
; DATOS banda_ataca_d: Saque de la banda de abajo, a la derecha: quien saca
;   0x0f2b..0x0f3f  (20 bytes)
DATA_banda_ataca_d:
	defb 098h,001h,0b8h,004h,070h,001h,0c8h,004h,080h,001h,000h,005h,090h,001h,030h,005h	; 0f2b  ....p.........0.
	defb 098h,001h,068h,005h	; 0f3b

; ----------------------------------------------------------------------
; DATOS banda_defiende_d: Los que defienden
;   0x0f3f..0x0f53  (20 bytes)
DATA_banda_defiende_d:
	defb 078h,001h,0a8h,004h,068h,001h,0e8h,004h,070h,001h,020h,005h,060h,001h,050h,005h	; 0f3f  x...h...p. .`.P.
	defb 080h,001h,058h,005h	; 0f4f

; ----------------------------------------------------------------------
; DATOS teclas_de_los_menus: Los cursores y el espacio: que tecla y que bit
;   0x0f53..0x0f5e  (11 bytes)
DATA_teclas_de_los_menus:
	defb 005h,045h,001h,046h,002h,044h,004h,047h,008h,040h,010h	; 0f53  .E.F.D.G.@.

; ----------------------------------------------------------------------
; DATOS teclas_del_1: Q, A, O, P y espacio; BS abandona y CTRL para
;   0x0f5e..0x0f6d  (15 bytes)
DATA_teclas_del_1:
	defb 007h,026h,001h,016h,002h,024h,004h,025h,008h,040h,010h,03dh,080h,031h,040h	; 0f5e  .&...$.%.@.=.1@

; ----------------------------------------------------------------------
; DATOS teclas_del_2: Los cursores y el espacio, el mismo del jugador 1
;   0x0f6d..0x0f78  (11 bytes)
DATA_teclas_del_2:
	defb 005h,045h,001h,046h,002h,044h,004h,047h,008h,040h,010h	; 0f6d  .E.F.D.G.@.

; ----------------------------------------------------------------------
; DATOS recuadro_del_menu: Cinco rectangulos: linea, columna, medidas y con
;   que
;   0x0f78..0x0f92  (26 bytes)
DATA_recuadro_del_menu:
	defb 005h,030h,018h,036h,080h,000h,030h,018h,002h,080h,080h,030h,0e8h,002h,080h,001h	; 0f78  .0.6..0....0....
	defb 030h,018h,038h,001h,0ffh,0afh,018h,038h,001h,0ffh	; 0f88  0.8....8..

; ----------------------------------------------------------------------
; DATOS menu_principal: Cinco opciones: su texto y su rutina
;   0x0f92..0x0fa9  (23 bytes)
DATA_menu_principal:
	defb 005h,0a9h,00fh,03ah,004h,0b7h,00fh,075h,004h,0c5h,00fh,0cah,004h,0d4h,00fh,0cah	; 0f92  ...:...u........
	defb 004h,0dfh,00fh,092h,005h,0ffh,0ffh	; 0fa2

; ----------------------------------------------------------------------
; DATOS textos_principal: JUGADORES, CONTROLES, DIFICULTAD, TIEMPO y PARTIDO
;   0x0fa9..0x0feb  (66 bytes)
DATA_textos_principal:
	defb 0ffh,038h,020h,020h,04ah,055h,047h,041h,044h,04fh,052h,045h,053h,000h,0ffh,050h	; 0fa9  .8  JUGADORES..P
	defb 020h,020h,043h,04fh,04eh,054h,052h,04fh,04ch,045h,053h,000h,0ffh,068h,020h,020h	; 0fb9    CONTROLES..h  
	defb 044h,049h,046h,049h,043h,055h,04ch,054h,041h,044h,000h,0ffh,080h,020h,020h,054h	; 0fc9  DIFICULTAD...  T
	defb 049h,045h,04dh,050h,04fh,000h,0ffh,098h,020h,020h,050h,041h,052h,054h,049h,044h	; 0fd9  IEMPO...  PARTID
	defb 04fh,000h	; 0fe9

; ----------------------------------------------------------------------
; DATOS menu_de_jugadores: Tres opciones
;   0x0feb..0x0ffa  (15 bytes)
DATA_menu_de_jugadores:
	defb 003h,0fah,00fh,045h,004h,007h,010h,054h,004h,014h,010h,064h,004h,0ffh,0ffh	; 0feb  ...E...T...d...

; ----------------------------------------------------------------------
; DATOS textos_de_jugadores: JUEGA 1, JUEGAN 2 y MODO DEMO
;   0x0ffa..0x1022  (40 bytes)
DATA_textos_de_jugadores:
	defb 0ffh,050h,020h,020h,04ah,055h,045h,047h,041h,020h,020h,031h,000h,0ffh,068h,020h	; 0ffa  .P  JUEGA  1..h 
	defb 020h,04ah,055h,045h,047h,041h,04eh,020h,032h,000h,0ffh,080h,020h,020h,04dh,04fh	; 100a   JUEGAN 2...  MO
	defb 044h,04fh,020h,044h,045h,04dh,04fh,000h	; 101a  DO DEMO.

; ----------------------------------------------------------------------
; DATOS menu_de_controles: Dos opciones
;   0x1022..0x102d  (11 bytes)
DATA_menu_de_controles:
	defb 002h,04bh,010h,080h,004h,059h,010h,08bh,004h,0ffh,0ffh	; 1022  .K...Y.....

; ----------------------------------------------------------------------
; DATOS menu_del_jugador_1: Tres opciones
;   0x102d..0x103c  (15 bytes)
DATA_menu_del_jugador_1:
	defb 003h,067h,010h,096h,004h,073h,010h,09eh,004h,08fh,010h,0a5h,004h,0ffh,0ffh	; 102d  .g...s.........

; ----------------------------------------------------------------------
; DATOS menu_del_jugador_2: Tres opciones
;   0x103c..0x104b  (15 bytes)
DATA_menu_del_jugador_2:
	defb 003h,067h,010h,0b0h,004h,081h,010h,0b8h,004h,08fh,010h,0bfh,004h,0ffh,0ffh	; 103c  .g.............

; ----------------------------------------------------------------------
; DATOS textos_de_controles: JUGADOR 1 y 2, TECLADO, JOYSTIK 1 y 2, y REDEFINE
;   0x104b..0x109c  (81 bytes)
DATA_textos_de_controles:
	defb 0ffh,058h,020h,020h,04ah,055h,047h,041h,044h,04fh,052h,020h,031h,000h,0ffh,078h	; 104b  .X  JUGADOR 1..x
	defb 020h,020h,04ah,055h,047h,041h,044h,04fh,052h,020h,032h,000h,0ffh,050h,020h,020h	; 105b    JUGADOR 2..P  
	defb 054h,045h,043h,04ch,041h,044h,04fh,000h,0ffh,068h,020h,020h,04ah,04fh,059h,053h	; 106b  TECLADO..h  JOYS
	defb 054h,049h,04bh,020h,031h,000h,0ffh,068h,020h,020h,04ah,04fh,059h,053h,054h,049h	; 107b  TIK 1..h  JOYSTI
	defb 04bh,020h,032h,000h,0ffh,080h,020h,020h,052h,045h,044h,045h,046h,049h,04eh,045h	; 108b  K 2...  REDEFINE
	defb 000h	; 109b

; ----------------------------------------------------------------------
; DATOS texto_amateur: AMATEUR, del 0 al 3
;   0x109c..0x10ab  (15 bytes)
DATA_texto_amateur:
	defb 0ffh,058h,028h,020h,020h,041h,04dh,041h,054h,045h,055h,052h,020h,020h,000h	; 109c  .X(  AMATEUR  .

; ----------------------------------------------------------------------
; DATOS texto_profesional: PROFESIONAL, del 4 al 6
;   0x10ab..0x10ba  (15 bytes)
DATA_texto_profesional:
	defb 0ffh,058h,028h,050h,052h,04fh,046h,045h,053h,049h,04fh,04eh,041h,04ch,000h	; 10ab  .X(PROFESIONAL.

; ----------------------------------------------------------------------
; DATOS texto_nba: N B A, del 7 al 9
;   0x10ba..0x10c9  (15 bytes)
DATA_texto_nba:
	defb 0ffh,058h,028h,020h,020h,020h,04eh,020h,042h,020h,041h,020h,020h,020h,000h	; 10ba  .X(   N B A   .

; ----------------------------------------------------------------------
; DATOS sitio_de_la_dificultad: Donde se escribe
;   0x10c9..0x10cf  (6 bytes)
DATA_sitio_de_la_dificultad:
	defb 0ffh,078h,068h,020h,020h,000h	; 10c9

; ----------------------------------------------------------------------
; DATOS cifras_de_la_dificultad: Del 0 al 9
;   0x10cf..0x10e3  (20 bytes)
DATA_cifras_de_la_dificultad:
	defb 020h,030h,020h,031h,020h,032h,020h,033h,020h,034h,020h,035h,020h,036h,020h,037h	; 10cf   0 1 2 3 4 5 6 7
	defb 020h,038h,020h,039h	; 10df

; ----------------------------------------------------------------------
; DATOS texto_minutos: MINUTOS
;   0x10e3..0x10ee  (11 bytes)
DATA_texto_minutos:
	defb 0ffh,058h,048h,04dh,049h,04eh,055h,054h,04fh,053h,000h	; 10e3  .XHMINUTOS.

; ----------------------------------------------------------------------
; DATOS sitio_de_los_minutos: Donde se escriben
;   0x10ee..0x10f4  (6 bytes)
DATA_sitio_de_los_minutos:
	defb 0ffh,078h,070h,020h,020h,000h	; 10ee

; ----------------------------------------------------------------------
; DATOS cifras_de_los_minutos: De 02 a 20
;   0x10f4..0x1108  (20 bytes)
DATA_cifras_de_los_minutos:
	defb 030h,032h,030h,034h,030h,036h,030h,038h,031h,030h,031h,032h,031h,034h,031h,036h	; 10f4  0204060810121416
	defb 031h,038h,032h,030h	; 1104

; ----------------------------------------------------------------------
; DATOS textos_de_las_teclas: Donde esta cada uno
;   0x1108..0x1112  (10 bytes)
DATA_textos_de_las_teclas:
	defb 012h,011h,01bh,011h,023h,011h,02dh,011h,036h,011h	; 1108  ....#.-.6.

; ----------------------------------------------------------------------
; DATOS nombres_de_las_teclas: ARRIBA, ABAJO, IZQUIERDA, DERECHA y DISPARO
;   0x1112..0x113f  (45 bytes)
DATA_nombres_de_las_teclas:
	defb 020h,020h,041h,052h,052h,049h,042h,041h,000h,020h,020h,041h,042h,041h,04ah,04fh	; 1112    ARRIBA.  ABAJO
	defb 000h,049h,05ah,051h,055h,049h,045h,052h,044h,041h,000h,020h,044h,045h,052h,045h	; 1122  .IZQUIERDA. DERE
	defb 043h,048h,041h,000h,020h,044h,049h,053h,050h,041h,052h,04fh,000h	; 1132  CHA. DISPARO.

; ----------------------------------------------------------------------
; DATOS recuadro_fuera: Cinco rectangulos
;   0x113f..0x1159  (26 bytes)
DATA_recuadro_fuera:
	defb 005h,068h,050h,018h,018h,000h,068h,050h,002h,018h,080h,068h,0a8h,002h,018h,001h	; 113f  .hP...hP...h....
	defb 068h,050h,018h,001h,0ffh,07fh,050h,018h,001h,0ffh	; 114f  hP....P...

; ----------------------------------------------------------------------
; DATOS recuadro_ancho: Cinco rectangulos
;   0x1159..0x1173  (26 bytes)
DATA_recuadro_ancho:
	defb 005h,068h,020h,030h,018h,000h,068h,020h,002h,018h,080h,068h,0d8h,002h,018h,001h	; 1159  .h 0..h ...h....
	defb 068h,020h,030h,001h,0ffh,07fh,020h,030h,001h,0ffh	; 1169  h 0... 0..

; ----------------------------------------------------------------------
; DATOS recuadro_dobles: Cinco rectangulos
;   0x1173..0x118d  (26 bytes)
DATA_recuadro_dobles:
	defb 005h,068h,048h,01ch,018h,000h,068h,048h,002h,018h,080h,068h,0b0h,002h,018h,001h	; 1173  .hH...hH...h....
	defb 068h,048h,01ch,001h,0ffh,07fh,048h,01ch,001h,0ffh	; 1183  hH....H...

; ----------------------------------------------------------------------
; DATOS recuadro_personal: Cinco rectangulos
;   0x118d..0x11a7  (26 bytes)
DATA_recuadro_personal:
	defb 005h,068h,038h,024h,018h,000h,068h,038h,002h,018h,080h,068h,0c0h,002h,018h,001h	; 118d  .h8$..h8...h....
	defb 068h,038h,024h,001h,0ffh,07fh,038h,024h,001h,0ffh	; 119d  h8$...8$..

; ----------------------------------------------------------------------
; DATOS recuadro_descanso: Cinco rectangulos
;   0x11a7..0x11c1  (26 bytes)
DATA_recuadro_descanso:
	defb 005h,068h,038h,024h,018h,000h,068h,038h,002h,018h,080h,068h,0c0h,002h,018h,001h	; 11a7  .h8$..h8...h....
	defb 068h,038h,024h,001h,0ffh,07fh,038h,024h,001h,0ffh	; 11b7  h8$...8$..

; ----------------------------------------------------------------------
; DATOS recuadro_final: Cinco rectangulos
;   0x11c1..0x11db  (26 bytes)
DATA_recuadro_final:
	defb 005h,060h,008h,03ch,028h,000h,060h,008h,002h,028h,080h,060h,0f0h,002h,028h,001h	; 11c1  .`.<(.`..(.`..(.
	defb 060h,008h,03ch,001h,0ffh,087h,008h,03ch,001h,0ffh	; 11d1  `.<....<..

; ----------------------------------------------------------------------
; DATOS textos_de_los_avisos: FUERA, CAMPO ATRAS, DOBLES, PERSONAL, DESCANSO,
;   FINAL, los tres del final y 30 SEGUNDOS
;   0x11db..0x1283  (168 bytes)
DATA_textos_de_los_avisos:
	defb 0ffh,06ch,058h,046h,055h,045h,052h,041h,000h,0ffh,06ch,028h,043h,041h,04dh,050h	; 11db  .lXFUERA..l(CAMP
	defb 04fh,020h,041h,054h,052h,041h,053h,000h,0ffh,06ch,050h,044h,04fh,042h,04ch,045h	; 11eb  O ATRAS..lPDOBLE
	defb 053h,000h,0ffh,06ch,040h,050h,045h,052h,053h,04fh,04eh,041h,04ch,000h,0ffh,06ch	; 11fb  S..l@PERSONAL..l
	defb 040h,044h,045h,053h,043h,041h,04eh,053h,04fh,000h,0ffh,06ch,058h,046h,049h,04eh	; 120b  @DESCANSO..lXFIN
	defb 041h,04ch,000h,0ffh,064h,010h,047h,041h,04eh,041h,020h,045h,04ch,020h,045h,051h	; 121b  AL..d.GANA EL EQ
	defb 055h,049h,050h,04fh,0ffh,074h,058h,04ch,04fh,043h,041h,04ch,000h,0ffh,064h,010h	; 122b  UIPO.tXLOCAL..d.
	defb 047h,041h,04eh,041h,020h,045h,04ch,020h,045h,051h,055h,049h,050h,04fh,0ffh,074h	; 123b  GANA EL EQUIPO.t
	defb 038h,056h,049h,053h,049h,054h,041h,04eh,054h,045h,000h,0ffh,064h,010h,048h,041h	; 124b  8VISITANTE..d.HA
	defb 04eh,020h,020h,052h,045h,053h,055h,04ch,054h,041h,044h,04fh,0ffh,074h,038h,045h	; 125b  N  RESULTADO.t8E
	defb 04dh,050h,041h,054h,041h,044h,04fh,053h,000h,0ffh,06ch,028h,033h,030h,020h,053h	; 126b  MPATADOS..l(30 S
	defb 045h,047h,055h,04eh,044h,04fh,053h,000h	; 127b  EGUNDOS.

; ----------------------------------------------------------------------
; DATOS avisos: El recuadro y el texto de cada uno
;   0x1283..0x12ab  (40 bytes)
DATA_avisos:
	defb 03fh,011h,0dbh,011h,059h,011h,0e4h,011h,059h,011h,074h,012h,073h,011h,0f3h,011h	; 1283  ?...Y...Y.t.s...
	defb 08dh,011h,0fdh,011h,0a7h,011h,009h,012h,03fh,011h,015h,012h,0c1h,011h,01eh,012h	; 1293  ........?.......
	defb 0c1h,011h,038h,012h,0c1h,011h,056h,012h	; 12a3  ..8...V.

; ======================================================================
; CODIGO 0x12ab..0x19d8  (1837 bytes)
; ======================================================================


pinta_la_pista:		; Los trozos que se ven en esta parte
	call trozos_que_se_ven		;12ab   ; IX, la lista de este trozo de pista
	ret z			;12ae   ; sale de pinta_la_pista si trozos_que_se_ven vuelve con Z
pinta_la_pista_1:
	push bc			;12af   ; guarda BC mientras llama a pinta_un_trozo
	ld e,(ix+000h)		;12b0   ; el trozo
	ld d,(ix+001h)		;12b3   ; el trozo, byte alto
	push de			;12b6   ; DE pasa a IY
	pop iy		;12b7   ; y ya esta en IY
	call pinta_un_trozo		;12b9   ; su dibujo, su X y su Y
	inc ix		;12bc   ; IX al byte siguiente
	inc ix		;12be   ; IX al byte siguiente
	pop bc			;12c0   ; BC otra vez, como en 0x12AF
	djnz pinta_la_pista_1		;12c1   ; repite desde 0x12AF, B vueltas: el trozo
	ret			;12c3   ; fin de pinta_la_pista
pinta_un_trozo:		; Su dibujo, su X y su Y
	ld e,(iy+001h)		;12c4   ; su X
	ld d,(iy+002h)		;12c7   ; su X, byte alto
	ld (08b33h),de		;12ca   ; guarda la X de lo que se pinta
	ld l,(iy+003h)		;12ce   ; su Y
	ld h,(iy+004h)		;12d1   ; su Y, byte alto
	ld (08b35h),hl		;12d4   ; guarda la Y de lo que se pinta
	ld l,(iy+000h)		;12d7   ; que dibujo de la pista
	ld h,000h		;12da   ; H a cero, para multiplicar solo L
	add hl,hl			;12dc   ; x 2: que dibujo de la pista
	ld de,07432h		;12dd   ; los dibujos de la pista
	add hl,de			;12e0   ; HL + los dibujos de la pista
	ld a,(hl)			;12e1   ; lee el byte que toca
	inc hl			;12e2   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;12e3   ; H, de los dibujos de la pista
	ld l,a			;12e4   ; los dibujos de la pista, a L
	call medidas_del_dibujo		;12e5   ; ancho, alto y si va sin mascara
	call recorta_el_dibujo		;12e8   ; lo que cae dentro
	ret c			;12eb   ; sale de pinta_un_trozo si recorta_el_dibujo vuelve con C
	push hl			;12ec   ; guarda HL, que saldra en BC
	push de			;12ed   ; guarda DE mientras llama a desde_donde_el_color y desde_donde_se_ve
	call desde_donde_el_color		;12ee   ; lo mismo, para los colores
	ld bc,(08addh)		;12f1   ; el color, o donde estan
	add hl,bc			;12f5   ; HL + el color, o donde estan
	ld (08ad6h),hl		;12f6   ; guarda los colores del trozo de pista
	call desde_donde_se_ve		;12f9   ; HL, lo que se salta del dibujo por estar fuera
	pop de			;12fc   ; DE otra vez: ancho del dibujo, en medias columnas
	pop bc			;12fd   ; BC, con lo que habia en HL
	add hl,bc			;12fe   ; HL + BC
	ld a,(08aech)		;12ff   ; ancho del dibujo, en medias columnas
	ld c,a			;1302   ; ancho del dibujo, en medias columnas, a C
	ld a,(08b2eh)		;1303   ; alto que se ve
	ld b,a			;1306   ; alto que se ve, a B
	ld a,(08b2ch)		;1307   ; ancho que se ve
	jp pinta_trozo		;130a   ; los puntos y los colores de un trozo de pista
trozos_que_se_ven:		; IX, la lista de este trozo de pista
	ld hl,(08b1ch)		;130d   ; X de la esquina de la ventana
	ld l,h			;1310   ; X de la esquina de la ventana, byte alto, a L
	ld h,000h		;1311   ; H a cero, para multiplicar solo L
	add hl,hl			;1313   ; x 2: X de la esquina de la ventana
	ld de,(07762h)		;1314   ; las listas de la pista
	add hl,de			;1318   ; HL + las listas de la pista
	ld e,(hl)			;1319   ; E, byte bajo de la direccion leida
	inc hl			;131a   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;131b   ; D, byte alto de la direccion leida
	ld a,d			;131c   ; DE es cero?
	or e			;131d   ; cero si los dos bytes de DE lo son
	ret z			;131e   ; sale de trozos_que_se_ven si es cero
	push de			;131f   ; DE pasa a IX
	pop ix		;1320   ; y ya esta en IX
	ld b,(ix+000h)		;1322   ; cuantos trozos
	inc ix		;1325   ; IX al byte siguiente
	ret			;1327   ; fin de trozos_que_se_ven
pisa_la_banda:		; Arriba o abajo, segun donde este
	ld (ix+009h),008h		;1328   ; velocidad en Y: 8
	call mitad_de_arriba		;132c   ; acarreo si esta en la mitad de arriba
	ret c			;132f   ; sale de pisa_la_banda si mitad_de_arriba vuelve con C
	ld (ix+009h),0f8h		;1330   ; velocidad en Y: 0xF8
	ret			;1334   ; fin de pisa_la_banda
postura_segun_direccion:		; Suma 48, 96, 144 o 192 a la postura, segun hacia donde va
	ld a,(ix+00bh)		;1335   ; tipo
	cp 00ah		;1338   ; tipo: 0x0A?
	ret nc			;133a   ; sale de postura_segun_direccion si es mayor o igual (tipo)
	ld a,(ix+008h)		;133b   ; velocidad en X
	or a			;133e   ; velocidad en X: es cero?
	jr nz,postura_segun_direccion_2		;133f   ; no: adelante, a 0x1356: velocidad en Y
	ld a,(ix+009h)		;1341   ; velocidad en Y
	or a			;1344   ; velocidad en Y: es cero?
	ret z			;1345   ; sale de postura_segun_direccion si es cero: velocidad en Y
	bit 7,(ix+009h)		;1346   ; mira el bit 7: velocidad en Y
	jr z,postura_segun_direccion_1		;134a   ; si: adelante, a 0x1351
	ld a,090h		;134c
	add a,c			;134e
	ld c,a			;134f
	ret			;1350   ; fin de postura_segun_direccion
postura_segun_direccion_1:
	ld a,0c0h		;1351
	add a,c			;1353
	ld c,a			;1354
	ret			;1355   ; fin de postura_segun_direccion
postura_segun_direccion_2:
	ld a,(ix+009h)		;1356   ; velocidad en Y
	or a			;1359   ; velocidad en Y: es cero?
	ret z			;135a   ; sale de postura_segun_direccion si es cero: velocidad en Y
	bit 7,(ix+009h)		;135b   ; mira el bit 7: velocidad en Y
	jr z,postura_segun_direccion_3		;135f   ; si: adelante, a 0x1366
	ld a,060h		;1361
	add a,c			;1363
	ld c,a			;1364
	ret			;1365   ; fin de postura_segun_direccion
postura_segun_direccion_3:
	ld a,030h		;1366
	add a,c			;1368
	ld c,a			;1369
	ret			;136a   ; fin de postura_segun_direccion
pon_aviso:		; Un cartel: FUERA, DOBLES...
	ld a,0ffh		;136b   ; 0xFF, para se deja a medias la vuelta por las fichas
	ld (08af3h),a		;136d   ; guarda se deja a medias la vuelta por las fichas
	ld (08ea7h),a		;1370   ; guarda si hay un aviso
	ld (08ea8h),hl		;1373   ; guarda el aviso pendiente
	ret			;1376   ; fin de pon_aviso
ensenia_el_aviso:		; El cartel pendiente, y espera
	ld hl,(08ea8h)		;1377   ; el aviso pendiente
	ld a,l			;137a   ; el aviso pendiente, byte bajo, a A
	or h			;137b   ; el aviso pendiente, byte bajo, junto con el aviso pendiente, byte alto
	ret z			;137c   ; sale de ensenia_el_aviso si es cero
	ld de,00000h		;137d
	ld (08ea8h),de		;1380   ; guarda el aviso pendiente
	ld a,012h		;1384   ; 0x12, para el color de los recuadros
	ld (08c31h),a		;1386   ; guarda el color de los recuadros
	call ensenia_cartel		;1389   ; el recuadro y el texto de HL
	ld c,0c8h		;138c   ; cuantos cuadros: 0xC8
	call espera_o_disparo		;138e   ; C cincuentavos de segundo, o hasta el disparo
	jp colores_de_la_pista		;1391   ; el fondo, de color
todos_abajo:		; Los diez jugadores, con los pies en el suelo
	ld iy,08c62h		;1394   ; la ficha del primero del equipo 1
	ld b,00ah		;1398   ; 10 vueltas
todos_abajo_1:
	ld (iy+007h),000h		;139a   ; que hace, a cero
	ld (iy+013h),000h		;139e   ; altura, a cero
	ld de,00022h		;13a2   ; 34: una fila mas, y vuelve las dos columnas
	add iy,de		;13a5   ; IY, 34 mas: a lo que sigue
	djnz todos_abajo_1		;13a7   ; repite desde 0x139A, 10 vueltas: que hace, a cero
	ret			;13a9   ; fin de todos_abajo
pinta_minutos:		; En el marcador
	ld a,(08ebch)		;13aa   ; los minutos
	ld b,010h		;13ad
	ld c,050h		;13af
	jp dos_cifras_del_marcador		;13b1   ; un numero de dos cifras
pinta_segundos:		; En el marcador
	ld a,(08ebdh)		;13b4   ; los segundos
	ld b,010h		;13b7
	ld c,068h		;13b9
	jp dos_cifras_del_marcador		;13bb   ; un numero de dos cifras
pinta_treinta_segundos:		; Lo que queda de posesion
	ld a,(08ebeh)		;13be   ; lo que queda de los treinta segundos
	ld b,010h		;13c1
	ld c,090h		;13c3
	jp dos_cifras_del_marcador		;13c5   ; un numero de dos cifras
pinta_la_parte:		; Primera o segunda
	ld a,(08ebbh)		;13c8   ; que parte es
	ld b,010h		;13cb
	ld c,0e8h		;13cd
	ld de,00004h		;13cf
	jp dos_cifras_del_marcador_1		;13d2   ; adelante, a 0x13D8
dos_cifras_del_marcador:		; Un numero de dos cifras
	ld de,00003h		;13d5
dos_cifras_del_marcador_1:
	ld h,000h		;13d8
	ld l,a			;13da   ; los minutos, a L
	jp escribe_numero		;13db   ; HL, con las cifras que siguen a la E
mira_al_companero:		; El que pasa se vuelve hacia quien recibe
	or a			;13de   ; A es cero?
	jr z,mira_al_companero_1		;13df   ; si: adelante, a 0x13E4: quita la marca: mira a la izquierda
	cp 003h		;13e1   ; 3?
	ret nz			;13e3   ; sale de mira_al_companero si no es igual
mira_al_companero_1:
	res 2,(ix+001h)		;13e4   ; quita la marca: mira a la izquierda
	ld iy,(08eb5h)		;13e8   ; a quien va el pase
	ld l,(iy+00eh)		;13ec   ; X
	ld h,(iy+00fh)		;13ef   ; X, byte alto
	call resta_x_de		;13f2   ; compara HL con la X de la ficha
	jr nc,mira_al_companero_2		;13f5   ; no: adelante, a 0x13FB: postura:
	set 2,(ix+001h)		;13f7   ; pone la marca: mira a la izquierda
mira_al_companero_2:
	ld (ix+00ah),020h		;13fb   ; postura: 0x20
	bit 2,(ix+001h)		;13ff   ; mira a la izquierda?
	jr z,mira_al_companero_3		;1403   ; no: adelante, a 0x1409: velocidad en Y:
	ld (ix+00ah),021h		;1405   ; postura: 0x21
mira_al_companero_3:
	ld (ix+009h),0f8h		;1409   ; velocidad en Y: 0xF8
	ld l,(iy+00ch)		;140d   ; Y
	ld h,(iy+00dh)		;1410   ; Y, byte alto
	call resta_y_de		;1413   ; compara HL con la Y de la ficha
	ret c			;1416   ; sale de mira_al_companero si resta_y_de vuelve con C
	ld (ix+009h),008h		;1417   ; velocidad en Y: 8
	ret			;141b   ; fin de mira_al_companero
salta_a_por_el:		; Un salto con los brazos arriba
	ld (ix+013h),010h		;141c   ; altura: 0x10
	ld (ix+00ah),012h		;1420   ; postura: 0x12
	bit 2,(ix+001h)		;1424   ; mira a la izquierda?
	jr z,salta_a_por_el_1		;1428   ; no: adelante, a 0x142E: separa al jugador de su sombra
	ld (ix+00ah),013h		;142a   ; postura: 0x13
salta_a_por_el_1:
	call altura_del_salto		;142e   ; separa al jugador de su sombra
	ld (ix+013h),000h		;1431   ; altura, a cero
	ret			;1435   ; fin de salta_a_por_el
espera_quieto:		; Parado, mirando a donde miraba
	ld iy,00c5fh		;1436   ; quieto, a la derecha
	call anima_segun_lado		;143a   ; tres bytes mas alla si mira a la izquierda
	ret			;143d   ; fin de espera_quieto
sitios_del_saque_1:		; Los de quien saca de banda, segun donde este
	push ix		;143e   ; guarda IX mientras llama a elige_sitios_1
	ld ix,08e82h		;1440   ; la ficha del balon
	call elige_sitios_1		;1444   ; uno de los cuatro repartos
	pop ix		;1447   ; IX otra vez, como en 0x143E
	push iy		;1449   ; IY pasa a DE
	pop de			;144b   ; y ya esta en DE
	ret			;144c   ; fin de sitios_del_saque_1
elige_sitios_1:		; Uno de los cuatro repartos
	call campo_izquierdo		;144d   ; acarreo si esta a la izquierda del centro
	jr c,elige_sitios_1_1		;1450   ; si: adelante, a 0x145F: sitios de banda
	ld iy,00edbh		;1452   ; sitios de banda, arriba a la derecha, quien saca
	call mitad_de_arriba		;1456   ; acarreo si esta en la mitad de arriba
	ret c			;1459   ; sale de elige_sitios_1 si mitad_de_arriba vuelve con C
	ld iy,00f2bh		;145a   ; sitios de banda, abajo a la derecha, quien saca
	ret			;145e   ; fin de elige_sitios_1
elige_sitios_1_1:
	ld iy,00eb3h		;145f   ; sitios de banda, arriba a la izquierda, quien saca
	call mitad_de_arriba		;1463   ; acarreo si esta en la mitad de arriba
	ret c			;1466   ; sale de elige_sitios_1 si mitad_de_arriba vuelve con C
	ld iy,00f03h		;1467   ; sitios de banda, abajo a la izquierda, quien saca
	ret			;146b   ; fin de elige_sitios_1
sitios_del_saque_2:		; Los de quien defiende el saque de banda
	push ix		;146c   ; guarda IX mientras llama a elige_sitios_2
	ld ix,08e82h		;146e   ; la ficha del balon
	call elige_sitios_2		;1472   ; uno de los cuatro repartos
	pop ix		;1475   ; IX otra vez, como en 0x146C
	push iy		;1477   ; IY pasa a DE
	pop de			;1479   ; y ya esta en DE
	ret			;147a   ; fin de sitios_del_saque_2
elige_sitios_2:		; Uno de los cuatro repartos
	call campo_izquierdo		;147b   ; acarreo si esta a la izquierda del centro
	jr c,elige_sitios_2_1		;147e   ; si: adelante, a 0x148D: sitios de banda
	ld iy,00eefh		;1480   ; sitios de banda, arriba a la derecha, quien defiende
	call mitad_de_arriba		;1484   ; acarreo si esta en la mitad de arriba
	ret c			;1487   ; sale de elige_sitios_2 si mitad_de_arriba vuelve con C
	ld iy,00f3fh		;1488   ; sitios de banda, abajo a la derecha, quien defiende
	ret			;148c   ; fin de elige_sitios_2
elige_sitios_2_1:
	ld iy,00ec7h		;148d   ; sitios de banda, arriba a la izquierda, quien defiende
	call mitad_de_arriba		;1491   ; acarreo si esta en la mitad de arriba
	ret c			;1494   ; sale de elige_sitios_2 si mitad_de_arriba vuelve con C
	ld iy,00f17h		;1495   ; sitios de banda, abajo a la izquierda, quien defiende
	ret			;1499   ; fin de elige_sitios_2
con_mando_si_ataca:		; El mando vale si lleva el balon
	xor a			;149a   ; A a cero, para si vale el mando
	ld (08ec1h),a		;149b   ; guarda si vale el mando
	ld a,(ix+003h)		;149e   ; estado
	cp 002h		;14a1   ; estado: 2?
	ret nz			;14a3   ; sale de con_mando_si_ataca si no es igual (estado)
	ld a,0ffh		;14a4   ; 0xFF, para si vale el mando
	ld (08ec1h),a		;14a6   ; guarda si vale el mando
	ret			;14a9   ; fin de con_mando_si_ataca
esta_en_su_sitio:		; Acarreo si esta en uno de sus ocho sitios
	ld a,(ix+00bh)		;14aa   ; tipo
	cp 005h		;14ad   ; tipo: 5?
	jr c,esta_en_su_sitio_1		;14af   ; si: adelante, a 0x14B3: los sitios de ataque
	sub 005h		;14b1   ; tipo - 5
esta_en_su_sitio_1:
	ld iy,00d43h		;14b3   ; los sitios de ataque
	ld de,00020h		;14b7   ; 32: una fila del mapa mas abajo
	or a			;14ba   ; tipo: es cero?
	jr z,esta_en_su_sitio_3		;14bb   ; si: adelante, a 0x14C2: 8 vueltas
	ld b,a			;14bd   ; tipo, a B
esta_en_su_sitio_2:
	add iy,de		;14be   ; IY, 32 mas: a lo que sigue
	djnz esta_en_su_sitio_2		;14c0   ; repite desde 0x14BE, B vueltas: 8 vueltas
esta_en_su_sitio_3:
	ld b,008h		;14c2   ; 8 vueltas
esta_en_su_sitio_4:
	ld l,(ix+01ah)		;14c4   ; Y a la que va
	ld h,(ix+01bh)		;14c7   ; Y a la que va, byte alto
	ld e,(iy+000h)		;14ca   ; Y del sitio
	ld d,(iy+001h)		;14cd   ; Y del sitio, byte alto
	or a			;14d0   ; sin acarreo, para restar bien
	sbc hl,de		;14d1   ; HL - DE
	jr nz,esta_en_su_sitio_6		;14d3   ; no: adelante, a 0x14FE
	ld l,(iy+002h)		;14d5   ; X del sitio
	ld h,(iy+003h)		;14d8   ; X del sitio, byte alto
	ld a,(ix+00bh)		;14db   ; tipo
	cp 005h		;14de   ; tipo: 5?
	jr c,esta_en_su_sitio_5		;14e0   ; si: adelante, a 0x14F1: X a la que va
	ld de,00018h		;14e2   ; 24: para sumarlo
	add hl,de			;14e5   ; HL + 24: para sumarlo
	ld de,0fb70h		;14e6   ; 1168 menos, al sumarlo
	add hl,de			;14e9   ; 24: para sumarlo + 1168 menos, al sumarlo
	ex de,hl			;14ea   ; HL pasa a DE, y al reves
	ld hl,00490h		;14eb
	or a			;14ee   ; sin acarreo, para restar bien
	sbc hl,de		;14ef   ; HL - 24: para sumarlo
esta_en_su_sitio_5:
	ld e,(ix+016h)		;14f1   ; X a la que va
	ld d,(ix+017h)		;14f4   ; X a la que va, byte alto
	or a			;14f7   ; sin acarreo, para restar bien
	sbc hl,de		;14f8   ; HL - DE
	jr nz,esta_en_su_sitio_6		;14fa   ; no: adelante, a 0x14FE
	scf			;14fc   ; acarreo: esta_en_su_sitio dice que no
	ret			;14fd   ; sale con acarreo de esta_en_su_sitio
esta_en_su_sitio_6:
	ld de,00004h		;14fe   ; 4: para sumarlo
	add iy,de		;1501   ; IY, 4 mas: a lo que sigue
	djnz esta_en_su_sitio_4		;1503   ; repite desde 0x14C4, 8 vueltas: Y a la que va
	or a			;1505   ; sin acarreo; Z si A es cero
	ret			;1506   ; fin de esta_en_su_sitio
otro_sitio:		; Uno de sus ocho sitios, al azar
	ld a,(ix+00bh)		;1507   ; tipo
	cp 005h		;150a   ; tipo: 5?
	jr c,otro_sitio_1		;150c   ; si: adelante, a 0x1510: los sitios de ataque
	sub 005h		;150e   ; tipo - 5
otro_sitio_1:
	ld hl,00d43h		;1510   ; los sitios de ataque
	ld de,00020h		;1513   ; 32: una fila del mapa mas abajo
	or a			;1516   ; tipo: es cero?
	jr z,otro_sitio_3		;1517   ; si: adelante, a 0x151D: un numero al azar en A
	ld b,a			;1519   ; tipo, a B
otro_sitio_2:
	add hl,de			;151a   ; los sitios de ataque + 32: una fila del mapa mas abajo
	djnz otro_sitio_2		;151b   ; repite desde 0x151A, B vueltas: un numero al azar en A
otro_sitio_3:
	ex de,hl			;151d   ; HL pasa a DE: los sitios de ataque
	call azar		;151e   ; un numero al azar en A
	and 007h		;1521   ; numero al azar: solo los bits de 7
	call cuatro_bytes_de		;1523   ; DE y BC, la entrada A de la tabla DE
	ld (ix+01ah),e		;1526   ; guarda Y a la que va
	ld (ix+01bh),d		;1529   ; guarda Y a la que va, byte alto
	push bc			;152c   ; BC pasa a HL
	pop hl			;152d   ; y ya esta en HL
	ld a,(ix+00bh)		;152e   ; tipo
	cp 005h		;1531   ; tipo: 5?
	jr c,otro_sitio_4		;1533   ; si: adelante, a 0x1544: X a la que va
	ld de,00018h		;1535   ; 24: para sumarlo
	add hl,de			;1538   ; HL + 24: para sumarlo
	ld de,0fb70h		;1539   ; 1168 menos, al sumarlo
	add hl,de			;153c   ; 24: para sumarlo + 1168 menos, al sumarlo
	ex de,hl			;153d   ; HL pasa a DE, y al reves
	ld hl,00490h		;153e
	or a			;1541   ; sin acarreo, para restar bien
	sbc hl,de		;1542   ; HL - 24: para sumarlo
otro_sitio_4:
	ld (ix+016h),l		;1544   ; guarda X a la que va
	ld (ix+017h),h		;1547   ; guarda X a la que va, byte alto
	ret			;154a   ; fin de otro_sitio
al_borde_de_la_banda:		; El balon, a la linea de banda; y suena el silbato
	push ix		;154b   ; guarda IX mientras llama a mitad_de_arriba
	ld ix,08e82h		;154d   ; la ficha del balon
	call mitad_de_arriba		;1551   ; acarreo si esta en la mitad de arriba
	pop ix		;1554   ; IX otra vez: la rutina
	ld hl,00110h		;1556   ; la rutina: aqui se vuelve al acabar y al abandonar
	jr c,al_borde_de_la_banda_1		;1559   ; si: adelante, a 0x155E: Y del balon
	ld hl,001b0h		;155b
al_borde_de_la_banda_1:
	ld (08e8eh),hl		;155e   ; guarda Y del balon
	ld a,001h		;1561   ; en que canal: 1
	ld hl,09a5dh		;1563   ; el silbato
	call pon_canal		;1566   ; la partitura HL en el canal A
	ret			;1569   ; fin de al_borde_de_la_banda
en_que_campo:		; 0 en el propio, 1 en el del contrario
	ld a,(ix+00bh)		;156a   ; tipo
	cp 005h		;156d   ; tipo: 5?
	jr nc,en_que_campo_2		;156f   ; no: adelante, a 0x157B: acarreo si esta a la izquierda del centro
	call campo_izquierdo		;1571   ; acarreo si esta a la izquierda del centro
	jr nc,en_que_campo_1		;1574   ; no: adelante, a 0x1578
	xor a			;1576   ; A a cero y Z
	ret			;1577   ; sale con A a cero y Z de en_que_campo
en_que_campo_1:
	ld a,001h		;1578
	ret			;157a   ; fin de en_que_campo
en_que_campo_2:
	call campo_izquierdo		;157b   ; acarreo si esta a la izquierda del centro
	jr c,en_que_campo_3		;157e   ; si: adelante, a 0x1582
	xor a			;1580   ; A a cero y Z
	ret			;1581   ; sale con A a cero y Z de en_que_campo
en_que_campo_3:
	ld a,001h		;1582
	ret			;1584   ; fin de en_que_campo
apunta_el_campo:		; El campo en que esta
	call en_que_campo		;1585   ; 0 en el propio, 1 en el del contrario
	ld (08ec3h),a		;1588   ; guarda en que campo estaba
	ret			;158b   ; fin de apunta_el_campo
ha_vuelto_atras:		; Acarreo si ha pasado del campo contrario al suyo
	ld a,(08ec3h)		;158c   ; en que campo estaba
	or a			;158f   ; en que campo estaba: es cero?
	jp z,no		;1590   ; si: sin acarreo
	call en_que_campo		;1593   ; 0 en el propio, 1 en el del contrario
	or a			;1596   ; el campo: es cero?
	jp z,si_		;1597   ; si: con acarreo
	jp no		;159a   ; sin acarreo
misma_linea:		; Z si tienen la misma Y
	ld l,(ix+00ch)		;159d   ; Y
	ld h,(ix+00dh)		;15a0   ; Y, byte alto
	ld e,(iy+00ch)		;15a3   ; Y
	ld d,(iy+00dh)		;15a6   ; Y, byte alto
	or a			;15a9   ; sin acarreo, para restar bien
	sbc hl,de		;15aa   ; HL - DE
	ret			;15ac   ; fin de misma_linea
estan_de_cara:		; Acarreo si se miran el uno al otro
	ld c,(ix+001h)		;15ad   ; marcas de lado
	ld b,(iy+001h)		;15b0   ; marcas de lado
	ld l,(ix+00eh)		;15b3   ; X
	ld h,(ix+00fh)		;15b6   ; X, byte alto
	ld e,(iy+00eh)		;15b9   ; X
	ld d,(iy+00fh)		;15bc   ; X, byte alto
	or a			;15bf   ; sin acarreo, para restar bien
	sbc hl,de		;15c0   ; HL - DE
	jr c,estan_de_cara_1		;15c2   ; si: adelante, a 0x15C7
	ld a,c			;15c4   ; marcas de lado, a A
	ld c,b			;15c5   ; marcas de lado, a C
	ld b,a			;15c6   ; marcas de lado, a B
estan_de_cara_1:
	bit 2,c		;15c7   ; mira a la izquierda?
	jp nz,no		;15c9   ; si: sin acarreo
	bit 2,b		;15cc   ; mira a la izquierda?
	jp z,no		;15ce   ; no: sin acarreo
	jp si_		;15d1   ; con acarreo
tiros_libres:		; El balon, a la linea del tiro libre del otro equipo
	ld a,(ix+00bh)		;15d4   ; tipo
balon_al_tiro_libre:		; 0x0400 o 0x0518 de X; y suena el silbato
	ld hl,00160h		;15d7
	ld de,00518h		;15da
	cp 005h		;15dd   ; 5?
	jr nc,balon_al_tiro_libre_1		;15df   ; no: adelante, a 0x15E4: Y del balon
	ld de,00400h		;15e1
balon_al_tiro_libre_1:
	ld (08e8eh),hl		;15e4   ; guarda Y del balon
	ld (08e90h),de		;15e7   ; guarda X del balon
	ld a,001h		;15eb   ; en que canal: 1
	ld hl,09a5dh		;15ed   ; el silbato
	call pon_canal		;15f0   ; la partitura HL en el canal A
	ret			;15f3   ; fin de balon_al_tiro_libre
compara:		; A: 0 si HL es DE, 1 si es mayor, 0xFF si es menor
	ld a,h			;15f4
	xor d			;15f5
	ld a,h			;15f6
	jp p,compara_2		;15f7   ; mismo signo: decide la resta
	add a,a			;15fa   ; el signo, al acarreo
compara_1:
	sbc a,a			;15fb
	ret c			;15fc   ; sale de compara si hay acarreo
	inc a			;15fd
	ret			;15fe   ; fin de compara
compara_2:
	cp d			;15ff
	jr nz,compara_1		;1600   ; no: atras, a 0x15FB
	ld a,l			;1602
	sub e			;1603
	jr nz,compara_1		;1604   ; no: atras, a 0x15FB
	ret			;1606   ; fin de compara
es_de_tres:		; Acarreo si el tiro vale tres
	ld iy,00de3h		;1607   ; la linea de tres de la derecha
	ld a,(ix+00bh)		;160b   ; tipo
	cp 005h		;160e   ; tipo: 5?
	jr c,es_de_tres_1		;1610   ; si: adelante, a 0x1619: X
	ld iy,00de9h		;1612   ; la linea de tres de la izquierda
	jp es_de_tres_4		;1616   ; adelante, a 0x1654: X
es_de_tres_1:
	ld l,(ix+00eh)		;1619   ; X
	ld h,(ix+00fh)		;161c   ; X, byte alto
	ld de,00018h		;161f   ; el otro: 0x0018
	add hl,de			;1622   ; HL + el otro: 0x0018
	ld e,(iy+000h)		;1623   ; X de la linea de tres
	ld d,(iy+001h)		;1626   ; X, byte alto
	call compara		;1629   ; A
	cp 001h		;162c   ; el resultado: 0, 1 o 0xFF: 1?
	jr z,es_de_tres_3		;162e   ; si: adelante, a 0x1632: Y
es_de_tres_2:
	scf			;1630   ; acarreo: es_de_tres dice que no
	ret			;1631   ; sale con acarreo de es_de_tres
es_de_tres_3:
	ld l,(ix+00ch)		;1632   ; Y
	ld h,(ix+00dh)		;1635   ; Y, byte alto
	ld e,(iy+002h)		;1638   ; Y de arriba
	ld d,(iy+003h)		;163b   ; Y de arriba, byte alto
	call compara		;163e   ; A
	cp 0ffh		;1641   ; es 0xFF? (A)
	jr z,es_de_tres_2		;1643   ; si: atras, a 0x1630
	ld e,(iy+004h)		;1645   ; Y de abajo
	ld d,(iy+005h)		;1648   ; Y de abajo, byte alto
	call compara		;164b   ; A
	cp 001h		;164e   ; el resultado: 0, 1 o 0xFF: 1?
	jr z,es_de_tres_2		;1650   ; si: atras, a 0x1630
	or a			;1652   ; sin acarreo; Z si A es cero
	ret			;1653   ; fin de es_de_tres
es_de_tres_4:
	ld l,(ix+00eh)		;1654   ; X
	ld h,(ix+00fh)		;1657   ; X, byte alto
	ld e,(iy+000h)		;165a   ; X de la linea de tres
	ld d,(iy+001h)		;165d   ; X, byte alto
	call compara		;1660   ; A
	cp 001h		;1663   ; el resultado: 0, 1 o 0xFF: 1?
	jp z,es_de_tres_2		;1665   ; si: atras, a 0x1630
	jp es_de_tres_3		;1668   ; atras, a 0x1632: Y
fuera_por_el_fondo:		; Sin acarreo si se ha salido por el fondo
	ld a,(ix+00ch)		;166b   ; Y
	and 0f8h		;166e   ; Y: solo los bits de 0xF8
	ld l,a			;1670   ; Y, a L
	ld h,(ix+00dh)		;1671   ; Y, byte alto
	ld de,0fee8h		;1674   ; 280 menos, al sumarlo
	add hl,de			;1677   ; HL + 280 menos, al sumarlo
	srl l		;1678   ; entre 8: Y, byte alto
	srl l		;167a   ; entre 8: Y, byte alto
	srl l		;167c   ; entre 8: Y, byte alto
	add hl,hl			;167e   ; x 2: Y, byte alto
	push hl			;167f   ; HL pasa a IY
	pop iy		;1680   ; y ya esta en IY
	ld de,00defh		;1682   ; la linea de fondo, segun la Y
	add iy,de		;1685   ; IY, 3567 mas: a lo que sigue
	ld l,(iy+000h)		;1687   ; X de la linea de fondo
	ld h,(iy+001h)		;168a   ; X, byte alto
	ld de,0fb70h		;168d   ; el otro: 0xFB70
	add hl,de			;1690   ; HL + el otro: 0xFB70
	add hl,de			;1691   ; el otro: 0xFB70 + el otro: 0xFB70
	ex de,hl			;1692   ; HL pasa a DE, y al reves
	ld hl,00000h		;1693   ; uno: 0
	or a			;1696   ; sin acarreo, para restar bien
	sbc hl,de		;1697   ; uno: 0 - el otro: 0xFB70
	ld e,(ix+00eh)		;1699   ; X
	ld d,(ix+00fh)		;169c   ; X, byte alto
	call compara		;169f   ; A
	cp 0ffh		;16a2   ; es 0xFF? (A)
	jp nz,fuera_por_el_fondo_1		;16a4   ; no: adelante, a 0x16BC
	ld hl,00008h		;16a7   ; uno: 8
	add hl,de			;16aa   ; uno: 8 + DE
	ex de,hl			;16ab   ; HL pasa a DE, y al reves
	ld l,(iy+000h)		;16ac   ; X de la linea de fondo
	ld h,(iy+001h)		;16af   ; X, byte alto
	call compara		;16b2   ; A
	cp 001h		;16b5   ; el resultado: 0, 1 o 0xFF: 1?
	jp nz,fuera_por_el_fondo_1		;16b7   ; no: adelante, a 0x16BC
	or a			;16ba   ; sin acarreo; Z si A es cero
	ret			;16bb   ; fin de fuera_por_el_fondo
fuera_por_el_fondo_1:
	scf			;16bc   ; acarreo: fuera_por_el_fondo dice que no
	ret			;16bd   ; sale con acarreo de fuera_por_el_fondo
en_su_sitio_del_libre_1:		; Acarreo si estan todos, para el tiro libre del equipo 1
	push ix		;16be   ; guarda IX mientras llama a estan_en_su_sitio
	ld ix,00e13h		;16c0   ; sitios del tiro libre del 1, quien ataca
	ld iy,08c62h		;16c4   ; la ficha del primero del equipo 1
	ld b,00ah		;16c8   ; 10 vueltas
	call estan_en_su_sitio		;16ca   ; de B jugadores, uno a uno
	pop ix		;16cd   ; IX otra vez, como en 0x16BE
	ret			;16cf   ; fin de en_su_sitio_del_libre_1
en_su_sitio_del_libre_2:		; Acarreo si estan todos, para el tiro libre del equipo 2
	push ix		;16d0   ; guarda IX mientras llama a estan_en_su_sitio
	ld ix,00e3bh		;16d2   ; sitios del tiro libre del 2, quien defiende
	ld iy,08c62h		;16d6   ; la ficha del primero del equipo 1
	ld b,00ah		;16da   ; 10 vueltas
	call estan_en_su_sitio		;16dc   ; de B jugadores, uno a uno
	pop ix		;16df   ; IX otra vez, como en 0x16D0
	ret			;16e1   ; fin de en_su_sitio_del_libre_2
estan_en_su_sitio:		; De B jugadores, uno a uno
	ld e,(ix+000h)		;16e2   ; Y del sitio
	ld d,(ix+001h)		;16e5   ; Y del sitio, byte alto
	ld l,(iy+00ch)		;16e8   ; Y
	ld h,(iy+00dh)		;16eb   ; Y, byte alto
	call compara		;16ee   ; A
	and a			;16f1   ; es cero? (A)
	jr z,estan_en_su_sitio_1		;16f2   ; si: adelante, a 0x16F6: X del sitio
	xor a			;16f4   ; A a cero y Z
	ret			;16f5   ; sale con A a cero y Z de estan_en_su_sitio
estan_en_su_sitio_1:
	ld e,(ix+002h)		;16f6   ; X del sitio
	ld d,(ix+003h)		;16f9   ; X del sitio, byte alto
	ld l,(iy+00eh)		;16fc   ; X
	ld h,(iy+00fh)		;16ff   ; X, byte alto
	call compara		;1702   ; A
	and a			;1705   ; es cero? (A)
	jr z,estan_en_su_sitio_2		;1706   ; si: adelante, a 0x170A
	xor a			;1708   ; A a cero y Z
	ret			;1709   ; sale con A a cero y Z de estan_en_su_sitio
estan_en_su_sitio_2:
	ld de,00022h		;170a   ; 34: una fila mas, y vuelve las dos columnas
	add iy,de		;170d   ; IY, 34 mas: a lo que sigue
	inc ix		;170f   ; IX al byte siguiente
	inc ix		;1711   ; IX al byte siguiente
	inc ix		;1713   ; IX al byte siguiente
	inc ix		;1715   ; IX al byte siguiente
	djnz estan_en_su_sitio		;1717   ; repite desde 0x16E2, 10 vueltas: Y del sitio
	scf			;1719   ; acarreo: estan_en_su_sitio dice que no
	ret			;171a   ; sale con acarreo de estan_en_su_sitio
companero_bajo_el_aro:		; Acarreo si hay otro del equipo bajo la canasta
	ld a,(ix+00bh)		;171b   ; tipo
	ld (08each),a		;171e   ; guarda un dato apartado
	push ix		;1721   ; guarda IX mientras llama a bajo_el_aro y cerca_por_el_fondo
	ld ix,08c62h		;1723   ; la ficha del primero del equipo 1
	cp 005h		;1727   ; tipo: 5?
	jr c,companero_bajo_el_aro_1		;1729   ; si: adelante, a 0x172F: 5 vueltas
	ld ix,08d0ch		;172b   ; la ficha del primero del equipo 2
companero_bajo_el_aro_1:
	ld b,005h		;172f   ; 5 vueltas
companero_bajo_el_aro_2:
	push bc			;1731   ; guarda BC mientras llama a bajo_el_aro y cerca_por_el_fondo
	ld a,(08each)		;1732   ; un dato apartado
	cp (ix+00bh)		;1735   ; tipo
	jr z,companero_bajo_el_aro_4		;1738   ; si: adelante, a 0x174D
	call bajo_el_aro		;173a   ; acarreo si esta a menos de 24 puntos de la canasta
	jr c,companero_bajo_el_aro_3		;173d   ; si: adelante, a 0x1744: el companero bajo el aro
	call cerca_por_el_fondo		;173f   ; acarreo si esta casi debajo y en la misma linea
	jr nc,companero_bajo_el_aro_4		;1742   ; no: adelante, a 0x174D
companero_bajo_el_aro_3:
	pop bc			;1744   ; BC otra vez: el companero bajo el aro
	ld (08eb7h),ix		;1745   ; guarda el companero bajo el aro
	pop ix		;1749   ; IX otra vez, como en 0x1721
	scf			;174b   ; acarreo: companero_bajo_el_aro dice que no
	ret			;174c   ; sale con acarreo de companero_bajo_el_aro
companero_bajo_el_aro_4:
	ld de,00022h		;174d   ; 34: una fila mas, y vuelve las dos columnas
	add ix,de		;1750   ; IX, 34 mas: a lo que sigue
	pop bc			;1752   ; saca BC, que se guardo antes de llegar aqui
	djnz companero_bajo_el_aro_2		;1753   ; repite desde 0x1731, 5 vueltas: un dato apartado
	pop ix		;1755   ; saca IX, que se guardo antes de llegar aqui
	ld hl,00000h		;1757
	ld (08eb7h),hl		;175a   ; guarda el companero bajo el aro
	or a			;175d   ; sin acarreo; Z si A es cero
	ret			;175e   ; fin de companero_bajo_el_aro
bajo_el_aro:		; Acarreo si esta a menos de 24 puntos de la canasta
	ld iy,08dd8h		;175f   ; la canasta de la derecha
	ld a,(ix+00bh)		;1763   ; tipo
	cp 005h		;1766   ; tipo: 5?
	jr c,bajo_el_aro_1		;1768   ; si: adelante, a 0x176E: A cuanto esta, sumando X e Y
	ld iy,08db6h		;176a   ; la canasta de la izquierda
bajo_el_aro_1:
	ld b,008h		;176e
	ld c,000h		;1770
	call distancia_a		;1772   ; A cuanto esta, sumando X e Y
	ld hl,(08eddh)		;1775   ; la distancia
	ld de,00018h		;1778   ; 24: para restarlo
	or a			;177b   ; sin acarreo, para restar bien
	sbc hl,de		;177c   ; la distancia - 24: para restarlo
	ret			;177e   ; fin de bajo_el_aro
cerca_por_el_fondo:		; Acarreo si esta casi debajo y en la misma linea
	ld hl,(08ed6h)		;177f   ; lo que los separa en X
	ld de,00028h		;1782   ; 40: para restarlo
	or a			;1785   ; sin acarreo, para restar bien
	sbc hl,de		;1786   ; lo que los separa en X - 40: para restarlo
	ret nc			;1788   ; sale de cerca_por_el_fondo si no hay acarreo
	ld hl,(08ed8h)		;1789   ; lo que los separa en Y
	ld a,l			;178c   ; lo que los separa en Y, byte bajo, a A
	or h			;178d   ; lo que los separa en Y, byte bajo, junto con lo que los separa en Y, byte alto
	jp nz,no		;178e   ; no: sin acarreo
	jp si_		;1791   ; con acarreo
cerca_por_el_fondo_1:
	or a			;1794   ; sin acarreo; Z si A es cero
	ret			;1795   ; fin de cerca_por_el_fondo
toca_el_balon:		; Acarreo si lo alcanza
	ld l,(ix+00ch)		;1796   ; Y
	ld h,(ix+00dh)		;1799   ; Y, byte alto
	ld e,(iy+00ch)		;179c   ; Y
	ld d,(iy+00dh)		;179f   ; Y, byte alto
	call resta_x		;17a2   ; compara HL y DE
	xor a			;17a5   ; A a cero, y sin acarreo
	or h			;17a6
	jr nz,cerca_por_el_fondo_1		;17a7   ; no: atras, a 0x1794
	ld a,008h		;17a9
	cp l			;17ab
	jr c,cerca_por_el_fondo_1		;17ac   ; si: atras, a 0x1794
	ld a,(iy+00bh)		;17ae   ; tipo
	call medidas_para_chocar		;17b1   ; BC, las del tipo A
	ld a,b			;17b4
	ld bc,(08f09h)		;17b5   ; el margen para alcanzar el balon
	add a,c			;17b9   ; A + el margen para alcanzar el balon
	ld c,a			;17ba
	push bc			;17bb   ; guarda BC mientras llama a medidas_para_chocar
	ld a,(ix+00bh)		;17bc   ; tipo
	call medidas_para_chocar		;17bf   ; BC, las del tipo A
	ld a,b			;17c2   ; su ancho para toca_por_x
	pop bc			;17c3   ; BC otra vez, como en 0x17BB
	jp toca_por_x		;17c4   ; acarreo si se tocan a lo ancho
mira_al_balon:		; Se vuelve hacia el lado del balon
	res 2,(ix+001h)		;17c7   ; quita la marca: mira a la izquierda
	call lado_del_balon		;17cb   ; acarreo segun a que lado esta el balon
	ret nc			;17ce   ; sale de mira_al_balon si lado_del_balon vuelve con NC
	set 2,(ix+001h)		;17cf   ; pone la marca: mira a la izquierda
	ret			;17d3   ; fin de mira_al_balon
anima_segun_lado:		; Tres bytes mas alla si mira a la izquierda
	bit 2,(ix+001h)		;17d4   ; mira a la izquierda?
	jp z,anima		;17d8   ; no: la animacion IY
	ld de,00003h		;17db   ; 3: para sumarlo
	add iy,de		;17de   ; IY, 3 mas: a lo que sigue
	jp anima		;17e0   ; la animacion IY
anda_hacia:		; Pone la velocidad segun las cuatro direcciones
	and 00fh		;17e3   ; A: solo los bits de 0x0F
	ld bc,00000h		;17e5
	bit 3,a		;17e8   ; bit 3 de A?
	jr z,anda_hacia_1		;17ea   ; no: adelante, a 0x17F1: pone la marca: mira a la izquierda
	ld c,l			;17ec
	res 2,(ix+001h)		;17ed   ; quita la marca: mira a la izquierda
anda_hacia_1:
	bit 2,a		;17f1   ; bit 2 de A?
	jr z,anda_hacia_2		;17f3   ; no: adelante, a 0x17FA
	ld c,h			;17f5
	set 2,(ix+001h)		;17f6   ; pone la marca: mira a la izquierda
anda_hacia_2:
	bit 0,a		;17fa   ; bit 0 de A?
	jr z,anda_hacia_3		;17fc   ; no: adelante, a 0x17FF: velocidad en X
	ld b,h			;17fe
anda_hacia_3:
	bit 1,a		;17ff   ; bit 1 de A?
	jr z,anda_hacia_4		;1801   ; no: adelante, a 0x1804: velocidad en X
	ld b,l			;1803
anda_hacia_4:
	ld (ix+008h),c		;1804   ; guarda velocidad en X
	ld (ix+009h),b		;1807   ; guarda velocidad en Y
	jp suma_velocidad		;180a   ; suma la velocidad a la posicion
decide_y_anda:		; El mando, si lo lleva una persona; si no, hacia su destino
	ld a,(08ec1h)		;180d   ; si vale el mando
	or a			;1810   ; si vale el mando: es cero?
	jr z,decide_y_anda_3		;1811   ; si: adelante, a 0x183F: X a la que va
	ld a,(ix+00bh)		;1813   ; tipo
	cp 005h		;1816   ; tipo: 5?
	ld a,(08c3ch)		;1818   ; quien lleva el equipo 2
	jr nc,decide_y_anda_1		;181b   ; no: adelante, a 0x1820: el que lleva el jugador 1
	ld a,(08c3bh)		;181d   ; quien lleva el equipo 1
decide_y_anda_1:
	or a			;1820   ; quien lleva el equipo 1: es cero?
	jr z,decide_y_anda_3		;1821   ; si: adelante, a 0x183F: X a la que va
	cp 001h		;1823   ; quien lleva el equipo 1: el jugador 1?
	jr nz,decide_y_anda_2		;1825   ; no: adelante, a 0x1831: el que lleva el jugador 2
	ld (08ec4h),ix		;1827   ; guarda el que lleva el jugador 1
	ld a,(08c34h)		;182b   ; el mando del 1
	jp decide_y_anda_6		;182e   ; adelante, a 0x1877: lo que corre
decide_y_anda_2:
	cp 002h		;1831   ; quien lleva el equipo 1: el jugador 2?
	jr nz,decide_y_anda_3		;1833   ; no: adelante, a 0x183F: X a la que va
	ld (08ec6h),ix		;1835   ; guarda el que lleva el jugador 2
	ld a,(08c35h)		;1839   ; el mando del 2
	jp decide_y_anda_6		;183c   ; adelante, a 0x1877: lo que corre
decide_y_anda_3:
	xor a			;183f   ; A a cero, para compara HL y DE
	ld l,(ix+016h)		;1840   ; X a la que va
	ld h,(ix+017h)		;1843   ; X a la que va, byte alto
	ld e,(ix+00eh)		;1846   ; X
	ld d,(ix+00fh)		;1849   ; X, byte alto
	call resta_x		;184c   ; compara HL y DE
	jr z,decide_y_anda_4		;184f   ; si: adelante, a 0x1859: Y a la que va
	set 3,a		;1851   ; pone el bit 3 de A
	jr nc,decide_y_anda_4		;1853   ; no: adelante, a 0x1859: Y a la que va
	res 3,a		;1855   ; quita el bit 3 de A
	set 2,a		;1857   ; pone el bit 2 de A
decide_y_anda_4:
	ld l,(ix+01ah)		;1859   ; Y a la que va
	ld h,(ix+01bh)		;185c   ; Y a la que va, byte alto
	ld e,(ix+00ch)		;185f   ; Y
	ld d,(ix+00dh)		;1862   ; Y, byte alto
	call resta_x		;1865   ; compara HL y DE
	jr z,decide_y_anda_5		;1868   ; si: adelante, a 0x1872
	set 1,a		;186a   ; pone el bit 1 de A
	jr nc,decide_y_anda_5		;186c   ; no: adelante, a 0x1872
	res 1,a		;186e   ; quita el bit 1 de A
	set 0,a		;1870   ; pone el bit 0 de A
decide_y_anda_5:
	or a			;1872   ; A es cero?
	jr nz,decide_y_anda_6		;1873   ; no: adelante, a 0x1877: lo que corre
	scf			;1875   ; acarreo: decide_y_anda dice que no
	ret			;1876   ; sale con acarreo de decide_y_anda
decide_y_anda_6:
	push af			;1877   ; guarda A y banderas: hace falta para otra cosa (lo que corre)
	ld a,(ix+021h)		;1878   ; lo que corre
	ld l,a			;187b   ; lo que corre, a L
	neg		;187c   ; lo que corre, con el signo cambiado
	ld h,a			;187e   ; lo que corre, a H
	pop af			;187f   ; A y banderas otra vez: pone la velocidad segun las cuatro
	call anda_hacia		;1880   ; pone la velocidad segun las cuatro direcciones
	or a			;1883   ; A es cero?
	ret nz			;1884   ; sale de decide_y_anda si no es cero: pone la velocidad segun las cuatro direcciones
	scf			;1885   ; acarreo: decide_y_anda dice que no
	ret			;1886   ; sale con acarreo de decide_y_anda
paso_de_ocho:		; Ocho puntos por imagen
	ld (ix+021h),008h		;1887   ; lo que corre: 8
	ret			;188b   ; fin de paso_de_ocho
cuatro_bytes_de:		; DE y BC, la entrada A de la tabla DE
	ld l,a			;188c
	ld h,000h		;188d   ; H a cero, para multiplicar solo L
	add hl,hl			;188f   ; HL x 2, y quedan 1
	add hl,hl			;1890   ; HL x 2, y ya esta
	add hl,de			;1891   ; HL + DE
	ld e,(hl)			;1892   ; E, byte bajo de la direccion leida
	inc hl			;1893   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;1894   ; D, byte alto de la direccion leida
	inc hl			;1895   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;1896   ; C, byte bajo de la direccion leida
	inc hl			;1897   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;1898   ; B, byte alto de la direccion leida
	ret			;1899   ; fin de cuatro_bytes_de
sitios_de_los_dos:		; El suyo y el del otro
	ld l,(ix+00eh)		;189a   ; X
	ld h,(ix+00fh)		;189d   ; X, byte alto
	ld (08ed2h),hl		;18a0   ; guarda X suya
	ld l,(iy+00eh)		;18a3   ; X
	ld h,(iy+00fh)		;18a6   ; X, byte alto
	ld (08eceh),hl		;18a9   ; guarda X del otro
	ld l,(ix+00ch)		;18ac   ; Y
	ld h,(ix+00dh)		;18af   ; Y, byte alto
	ld (08ed4h),hl		;18b2   ; guarda Y suya
	ld l,(iy+00ch)		;18b5   ; Y
	ld h,(iy+00dh)		;18b8   ; Y, byte alto
	ld (08ed0h),hl		;18bb   ; guarda Y del otro
	ret			;18be   ; fin de sitios_de_los_dos
sitios_corregidos:		; Lo mismo, contando B y C
	call sitios_de_los_dos		;18bf   ; el suyo y el del otro
	ld hl,(08eceh)		;18c2   ; X del otro
	ld e,c			;18c5
	ld d,000h		;18c6   ; D a cero: solo cuenta E
	add hl,de			;18c8   ; X del otro + DE
	ld (08eceh),hl		;18c9   ; guarda X del otro
	ld hl,(08ed2h)		;18cc   ; X suya
	ld e,b			;18cf
	add hl,de			;18d0   ; X suya + DE
	ld (08ed2h),hl		;18d1   ; guarda X suya
	ret			;18d4   ; fin de sitios_corregidos
rumbo_y_distancia:		; A que lado queda, y a cuanto
	call sitios_corregidos		;18d5   ; lo mismo, contando B y C
	jp rumbo		;18d8   ; una de ocho direcciones, u 8 si esta encima
distancia_a:		; A cuanto esta, sumando X e Y
	call sitios_corregidos		;18db   ; lo mismo, contando B y C
	jp suma_las_dos		;18de   ; la distancia, X mas Y
separacion_en_x:		; Y hacia que lado
	ld a,001h		;18e1   ; 1, para hacia que lado, en X
	ld (08edah),a		;18e3   ; guarda hacia que lado, en X
	ld de,(08ed2h)		;18e6   ; X suya
	ld hl,(08eceh)		;18ea   ; X del otro
	call resta_x		;18ed   ; compara HL y DE
	ld (08ed6h),hl		;18f0   ; guarda lo que los separa en X
	ret z			;18f3   ; sale de separacion_en_x si es cero: compara HL y DE
	ld a,000h		;18f4   ; 0, para hacia que lado, en X
	jr nc,separacion_en_x_1		;18f6   ; no: adelante, a 0x18FA: hacia que lado, en X
	ld a,002h		;18f8   ; 2, para hacia que lado, en X
separacion_en_x_1:
	ld (08edah),a		;18fa   ; guarda hacia que lado, en X
	ret			;18fd   ; fin de separacion_en_x
separacion_en_y:		; Y hacia que lado
	ld a,014h		;18fe   ; 0x14, para hacia que lado, en Y
	ld (08edbh),a		;1900   ; guarda hacia que lado, en Y
	ld de,(08ed4h)		;1903   ; Y suya
	ld hl,(08ed0h)		;1907   ; Y del otro
	call resta_x		;190a   ; compara HL y DE
	ld (08ed8h),hl		;190d   ; guarda lo que los separa en Y
	ret z			;1910   ; sale de separacion_en_y si es cero: compara HL y DE
	ld a,00ah		;1911   ; 0x0A, para hacia que lado, en Y
	jr nc,separacion_en_y_1		;1913   ; no: adelante, a 0x1917: hacia que lado, en Y
	ld a,01eh		;1915   ; 0x1E, para hacia que lado, en Y
separacion_en_y_1:
	ld (08edbh),a		;1917   ; guarda hacia que lado, en Y
	ret			;191a   ; fin de separacion_en_y
suma_las_dos:		; La distancia, X mas Y
	call separacion_en_x		;191b   ; Y hacia que lado
	call separacion_en_y		;191e   ; Y hacia que lado
	ld hl,(08ed6h)		;1921   ; lo que los separa en X
	ld de,(08ed8h)		;1924   ; lo que los separa en Y
	add hl,de			;1928   ; lo que los separa en X + lo que los separa en Y
	ld (08eddh),hl		;1929   ; guarda la distancia
	ret			;192c   ; fin de suma_las_dos
rumbo:		; Una de ocho direcciones, u 8 si esta encima
	call suma_las_dos		;192d   ; la distancia, X mas Y
	ld a,(08edah)		;1930   ; hacia que lado, en X
	ld hl,(08edbh)		;1933   ; hacia que lado, en Y
	add a,l			;1936   ; hacia que lado, en X + hacia que lado, en Y, byte bajo
	cp 00bh		;1937   ; hacia que lado, en X + hacia que lado: 0x0B?
	jr nz,rumbo_1		;1939   ; no: adelante, a 0x193F
	ld l,000h		;193b
	jr rumbo_9		;193d   ; adelante, a 0x1979: el rumbo
rumbo_1:
	cp 00ah		;193f   ; hacia que lado, en X + hacia que lado: 0x0A?
	jr nz,rumbo_2		;1941   ; no: adelante, a 0x1947
	ld l,001h		;1943
	jr rumbo_9		;1945   ; adelante, a 0x1979: el rumbo
rumbo_2:
	cp 014h		;1947   ; hacia que lado, en X + hacia que lado: 0x14?
	jr nz,rumbo_3		;1949   ; no: adelante, a 0x194F
	ld l,002h		;194b
	jr rumbo_9		;194d   ; adelante, a 0x1979: el rumbo
rumbo_3:
	cp 01eh		;194f   ; hacia que lado, en X + hacia que lado: 0x1E?
	jr nz,rumbo_4		;1951   ; no: adelante, a 0x1957
	ld l,003h		;1953
	jr rumbo_9		;1955   ; adelante, a 0x1979: el rumbo
rumbo_4:
	cp 01fh		;1957   ; hacia que lado, en X + hacia que lado: 0x1F?
	jr nz,rumbo_5		;1959   ; no: adelante, a 0x195F
	ld l,004h		;195b
	jr rumbo_9		;195d   ; adelante, a 0x1979: el rumbo
rumbo_5:
	cp 020h		;195f   ; hacia que lado, en X + hacia que lado: 0x20?
	jr nz,rumbo_6		;1961   ; no: adelante, a 0x1967
	ld l,005h		;1963
	jr rumbo_9		;1965   ; adelante, a 0x1979: el rumbo
rumbo_6:
	cp 016h		;1967   ; hacia que lado, en X + hacia que lado: 0x16?
	jr nz,rumbo_7		;1969   ; no: adelante, a 0x196F
	ld l,006h		;196b
	jr rumbo_9		;196d   ; adelante, a 0x1979: el rumbo
rumbo_7:
	cp 00ch		;196f   ; hacia que lado, en X + hacia que lado: 0x0C?
	jr nz,rumbo_8		;1971   ; no: adelante, a 0x1977: el rumbo
	ld l,007h		;1973
	jr rumbo_9		;1975   ; adelante, a 0x1979: el rumbo
rumbo_8:
	ld l,008h		;1977
rumbo_9:
	ld a,l			;1979
	ld (08edch),a		;197a   ; guarda el rumbo
	ret			;197d   ; fin de rumbo
sitio_a_unos_pasos:		; DE y BC, el sitio a unos pasos en ese rumbo
	push de			;197e   ; guarda DE mientras llama a cuatro_bytes_de
	ld de,00c93h		;197f   ; los pasos por rumbo
	call cuatro_bytes_de		;1982   ; DE y BC, la entrada A de la tabla DE
	ld (08ed4h),de		;1985   ; guarda Y suya
	ld (08ed2h),bc		;1989   ; guarda X suya
	pop de			;198d   ; DE otra vez: Y suya
	push de			;198e   ; guarda DE: el bucle lo gasta
	ld b,e			;198f
	ld hl,00000h		;1990   ; 0: a lo que se suma
	ld de,(08ed4h)		;1993   ; Y suya
sitio_a_unos_pasos_1:
	add hl,de			;1997   ; 0: a lo que se suma + Y suya
	djnz sitio_a_unos_pasos_1		;1998   ; repite desde 0x1997, B vueltas: Y suya
	ld (08ed4h),hl		;199a   ; guarda Y suya
	pop de			;199d   ; DE otra vez: X suya
	ld b,d			;199e
	ld hl,00000h		;199f   ; 0: a lo que se suma
	ld de,(08ed2h)		;19a2   ; X suya
sitio_a_unos_pasos_2:
	add hl,de			;19a6   ; 0: a lo que se suma + X suya
	djnz sitio_a_unos_pasos_2		;19a7   ; repite desde 0x19A6, B vueltas: X suya
	ld (08ed2h),hl		;19a9   ; guarda X suya
	ld hl,(08ed0h)		;19ac   ; Y del otro
	ld de,(08ed4h)		;19af   ; Y suya
	add hl,de			;19b3   ; Y del otro + Y suya
	ex de,hl			;19b4   ; HL pasa a DE: Y del otro
	ld hl,00118h		;19b5
	or a			;19b8   ; sin acarreo, para restar bien
	sbc hl,de		;19b9   ; HL - Y del otro
	jr c,sitio_a_unos_pasos_3		;19bb   ; si: adelante, a 0x19C2
	ld de,00118h		;19bd   ; 280: para restarlo
	jr sitio_a_unos_pasos_4		;19c0   ; adelante, a 0x19CD: X del otro
sitio_a_unos_pasos_3:
	ld hl,001a0h		;19c2
	or a			;19c5   ; sin acarreo, para restar bien
	sbc hl,de		;19c6   ; HL - Y del otro
	jr nc,sitio_a_unos_pasos_4		;19c8   ; no: adelante, a 0x19CD: X del otro
	ld de,001a0h		;19ca
sitio_a_unos_pasos_4:
	ld hl,(08eceh)		;19cd   ; X del otro
	ld bc,(08ed2h)		;19d0   ; X suya
	add hl,bc			;19d4   ; X del otro + X suya
	push hl			;19d5   ; HL pasa a BC
	pop bc			;19d6   ; y ya esta en BC
	ret			;19d7   ; fin de sitio_a_unos_pasos

; ----------------------------------------------------------------------
; DATOS suelto_leer_a: Leer el byte A de una tabla; nadie lo llama
;   0x19d8..0x19e0  (8 bytes)
DATA_suelto_leer_a:
	defb 085h,06fh,03eh,000h,08ch,067h,07eh,0c9h	; 19d8  .o>..g~.

; ----------------------------------------------------------------------
; DATOS cuentas_del_paso: Lo que queda en X y en Y, y los pasos de la recta
;   0x19e0..0x19ec  (12 bytes)
DATA_cuentas_del_paso:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 19e0  ............

; ======================================================================
; CODIGO 0x19ec..0x21c6  (2010 bytes)
; ======================================================================


dos_pasos:		; Dos pasos de linea recta
	call un_paso_en_recta		;19ec   ; hacia su destino, en linea recta
un_paso_en_recta:		; Hacia su destino, en linea recta; acarreo si ha llegado
	ld a,(ix+00eh)		;19ef   ; X
	and 0f8h		;19f2   ; X: solo los bits de 0xF8
	ld (ix+00eh),a		;19f4   ; guarda X
	ld a,(ix+00ch)		;19f7   ; Y
	and 0f8h		;19fa   ; Y: solo los bits de 0xF8
	ld (ix+00ch),a		;19fc   ; guarda Y
	ld a,(ix+016h)		;19ff   ; X a la que va
	and 0f8h		;1a02   ; X a la que va: solo los bits de 0xF8
	ld (ix+016h),a		;1a04   ; guarda X a la que va
	ld a,(ix+01ah)		;1a07   ; Y a la que va
	and 0f8h		;1a0a   ; Y a la que va: solo los bits de 0xF8
	ld (ix+01ah),a		;1a0c   ; guarda Y a la que va
	ld hl,00008h		;1a0f
	ld (019e8h),hl		;1a12   ; guarda el paso en X
	ld (019eah),hl		;1a15   ; guarda el paso en Y
	ld l,(ix+016h)		;1a18   ; X a la que va
	ld h,(ix+017h)		;1a1b   ; X a la que va, byte alto
	ld e,(ix+00eh)		;1a1e   ; X
	ld d,(ix+00fh)		;1a21   ; X, byte alto
	or a			;1a24   ; sin acarreo, para restar bien
	sbc hl,de		;1a25   ; HL - DE
	jr nc,un_paso_en_recta_1		;1a27   ; no: adelante, a 0x1A37: lo que falta en X
	ex de,hl			;1a29   ; HL pasa a DE, y al reves
	ld hl,00000h		;1a2a
	or a			;1a2d   ; sin acarreo, para restar bien
	sbc hl,de		;1a2e   ; HL - DE
	ld de,0fff8h		;1a30
	ld (019e8h),de		;1a33   ; guarda el paso en X
un_paso_en_recta_1:
	ld (019e0h),hl		;1a37   ; guarda lo que falta en X
	ld l,(ix+01ah)		;1a3a   ; Y a la que va
	ld h,(ix+01bh)		;1a3d   ; Y a la que va, byte alto
	ld e,(ix+00ch)		;1a40   ; Y
	ld d,(ix+00dh)		;1a43   ; Y, byte alto
	or a			;1a46   ; sin acarreo, para restar bien
	sbc hl,de		;1a47   ; HL - DE
	jr nc,un_paso_en_recta_2		;1a49   ; no: adelante, a 0x1A59: lo que falta en Y
	ex de,hl			;1a4b   ; HL pasa a DE, y al reves
	ld hl,00000h		;1a4c
	or a			;1a4f   ; sin acarreo, para restar bien
	sbc hl,de		;1a50   ; HL - DE
	ld de,0fff8h		;1a52   ; 8 menos, al sumarlo
	ld (019eah),de		;1a55   ; guarda el paso en Y
un_paso_en_recta_2:
	ld (019e2h),hl		;1a59   ; guarda lo que falta en Y
	ld de,(019e0h)		;1a5c   ; lo que falta en X
	add hl,de			;1a60   ; HL + lo que falta en X
	ld a,l			;1a61   ; lo que falta en X, byte bajo, a A
	or h			;1a62   ; lo que falta en X, byte bajo, junto con lo que falta en X, byte alto
	jr nz,un_paso_en_recta_3		;1a63   ; no: adelante, a 0x1A67: el paso en X
	scf			;1a65   ; acarreo: un_paso_en_recta dice que no
	ret			;1a66   ; sale con acarreo de un_paso_en_recta
un_paso_en_recta_3:
	ld de,(019e8h)		;1a67   ; el paso en X
	push de			;1a6b   ; guarda DE: hace falta para otra cosa (el paso en Y)
	ld de,(019eah)		;1a6c   ; el paso en Y
	push de			;1a70   ; guarda DE: hace falta para otra cosa (lo que falta en Y)
	ld hl,(019e2h)		;1a71   ; lo que falta en Y
	ld de,(019e0h)		;1a74   ; lo que falta en X
	or a			;1a78   ; lo que falta en X, byte bajo: es cero?
	push hl			;1a79   ; guarda HL: hace falta para otra cosa (lo que falta en Y)
	sbc hl,de		;1a7a   ; lo que falta en Y - lo que falta en X
	pop hl			;1a7c   ; HL otra vez: lo que falta en Y
	jr nc,un_paso_en_recta_4		;1a7d   ; no: adelante, a 0x1A90: lo que falta en X
	ld de,(019e2h)		;1a7f   ; lo que falta en Y
	ld (019e4h),de		;1a83   ; guarda lo que falta en el eje mas largo
	ld de,00000h		;1a87
	ld (019eah),de		;1a8a   ; guarda el paso en Y
	jr un_paso_en_recta_5		;1a8e   ; adelante, a 0x1AA7: lo que falta en X
un_paso_en_recta_4:
	ld de,(019e0h)		;1a90   ; lo que falta en X
	ld (019e4h),de		;1a94   ; guarda lo que falta en el eje mas largo
	ld de,(019e2h)		;1a98   ; lo que falta en Y
	ld (019e0h),de		;1a9c   ; guarda lo que falta en X
	ld de,00000h		;1aa0
	ld (019e8h),de		;1aa3   ; guarda el paso en X
un_paso_en_recta_5:
	ld de,(019e0h)		;1aa7   ; lo que falta en X
	ld (019e6h),de		;1aab   ; guarda lo que falta en el mas corto
	pop de			;1aaf   ; DE otra vez: lo que falta en Y
	ld (019e2h),de		;1ab0   ; guarda lo que falta en Y
	pop de			;1ab4   ; DE otra vez: lo que falta en X
	ld (019e0h),de		;1ab5   ; guarda lo que falta en X
	ld l,(ix+01ch)		;1ab9   ; cuenta de la recta
	ld h,(ix+01dh)		;1abc   ; cuenta de la recta, byte alto
	ld de,(019e6h)		;1abf   ; lo que falta en el mas corto
	or a			;1ac3   ; lo que falta en X, byte bajo: es cero?
	push hl			;1ac4   ; guarda HL: hace falta para otra cosa (lo que falta en el mas corto)
	sbc hl,de		;1ac5   ; HL - lo que falta en el mas corto
	pop hl			;1ac7   ; HL otra vez: lo que falta en el mas corto
	jr c,un_paso_en_recta_6		;1ac8   ; si: adelante, a 0x1AD1: lo que falta en el eje mas largo
	ld hl,(019e6h)		;1aca   ; lo que falta en el mas corto
	srl h		;1acd   ; entre 2: lo que falta en el mas corto
	rr l		;1acf   ; lo que falta en el mas corto, byte bajo: a la derecha, con el acarreo
un_paso_en_recta_6:
	ld de,(019e4h)		;1ad1   ; lo que falta en el eje mas largo
	add hl,de			;1ad5   ; lo que falta en el mas corto + lo que falta en el eje mas largo
	jr c,un_paso_en_recta_7		;1ad6   ; si: adelante, a 0x1AE3: lo que falta en el mas corto
	ld de,(019e6h)		;1ad8   ; lo que falta en el mas corto
	or a			;1adc   ; lo que falta en X, byte bajo: es cero?
	push hl			;1add   ; guarda HL: hace falta para otra cosa (lo que falta en el mas corto)
	sbc hl,de		;1ade   ; lo que falta en el mas corto - lo que falta en el mas corto
	pop hl			;1ae0   ; HL otra vez: lo que falta en el mas corto
	jr c,un_paso_en_recta_8		;1ae1   ; si: adelante, a 0x1AFA: cuenta de la recta
un_paso_en_recta_7:
	ld de,(019e6h)		;1ae3   ; lo que falta en el mas corto
	or a			;1ae7   ; sin acarreo, para restar bien
	sbc hl,de		;1ae8   ; HL - lo que falta en el mas corto
	ld de,(019e2h)		;1aea   ; lo que falta en Y
	ld (019eah),de		;1aee   ; guarda el paso en Y
	ld de,(019e0h)		;1af2   ; lo que falta en X
	ld (019e8h),de		;1af6   ; guarda el paso en X
un_paso_en_recta_8:
	ld (ix+01ch),l		;1afa   ; guarda cuenta de la recta
	ld (ix+01dh),h		;1afd   ; guarda cuenta de la recta, byte alto
	ld hl,(019e8h)		;1b00   ; el paso en X
	ld (ix+008h),l		;1b03   ; guarda velocidad en X
	ld e,(ix+00eh)		;1b06   ; X
	ld d,(ix+00fh)		;1b09   ; X, byte alto
	add hl,de			;1b0c   ; el paso en X + DE
	ld (ix+00eh),l		;1b0d   ; guarda X
	ld (ix+00fh),h		;1b10   ; guarda X, byte alto
	ld hl,(019eah)		;1b13   ; el paso en Y
	ld (ix+009h),l		;1b16   ; guarda velocidad en Y
	ld e,(ix+00ch)		;1b19   ; Y
	ld d,(ix+00dh)		;1b1c   ; Y, byte alto
	add hl,de			;1b1f   ; el paso en Y + DE
	ld (ix+00ch),l		;1b20   ; guarda Y
	ld (ix+00dh),h		;1b23   ; guarda Y, byte alto
	or a			;1b26   ; sin acarreo; Z si A es cero
	ret			;1b27   ; fin de un_paso_en_recta
suma_puntos:		; En el marcador de quien los ha metido
	or a			;1b28   ; A es cero?
	jr nz,suma_puntos_1		;1b29   ; no: adelante, a 0x1B4A: los puntos del local
	ld hl,08eb9h		;1b2b   ; los puntos del local
	ld b,008h		;1b2e   ; 8 vueltas
	ld c,028h		;1b30
	ld a,(08c3bh)		;1b32   ; quien lleva el equipo 1
	cp 003h		;1b35   ; quien lleva el equipo 1: el MSX, en la demo?
	jr z,suma_puntos_3		;1b37   ; si: adelante, a 0x1B5F: los puntos del tiro
	ld a,(08c3ch)		;1b39   ; quien lleva el equipo 2
	cp 003h		;1b3c   ; quien lleva el equipo 2: el MSX, en la demo?
	jr z,suma_puntos_3		;1b3e   ; si: adelante, a 0x1B5F: los puntos del tiro
	ld hl,08ebah		;1b40   ; los puntos del visitante
	ld b,008h		;1b43   ; 8 vueltas
	ld c,0b8h		;1b45
	jp suma_puntos_3		;1b47   ; adelante, a 0x1B5F: los puntos del tiro
suma_puntos_1:
	cp 001h		;1b4a   ; 1?
	jr nz,suma_puntos_2		;1b4c   ; no: adelante, a 0x1B58: los puntos del visitante
	ld hl,08eb9h		;1b4e   ; los puntos del local
	ld b,008h		;1b51   ; 8 vueltas
	ld c,028h		;1b53
	jp suma_puntos_3		;1b55   ; adelante, a 0x1B5F: los puntos del tiro
suma_puntos_2:
	ld hl,08ebah		;1b58   ; los puntos del visitante
	ld b,008h		;1b5b   ; 8 vueltas
	ld c,0b8h		;1b5d
suma_puntos_3:
	ld a,(08eafh)		;1b5f   ; los puntos del tiro
	add a,(hl)			;1b62   ; los puntos del tiro + los puntos del visitante
	ld (hl),a			;1b63   ; lo guarda en los puntos del visitante
	ld h,000h		;1b64
	ld l,a			;1b66   ; los puntos del tiro + los puntos del visitante, a L
	ld de,00002h		;1b67
	jp escribe_numero		;1b6a   ; HL, con las cifras que siguen a la E
el_mas_cercano:		; La ficha de IY en adelante que esta mas cerca
	ld hl,0ffffh		;1b6d
	ld (08ee1h),hl		;1b70   ; guarda la distancia del mas cercano
el_mas_cercano_1:
	push bc			;1b73   ; guarda BC mientras llama a distancia_a
	ld b,000h		;1b74
	ld c,008h		;1b76
	call distancia_a		;1b78   ; A cuanto esta, sumando X e Y
	ld hl,(08eddh)		;1b7b   ; la distancia
	ld de,(08ee1h)		;1b7e   ; la distancia del mas cercano
	or a			;1b82   ; sin acarreo
	push hl			;1b83   ; guarda HL: hace falta para otra cosa (el mas cercano)
	sbc hl,de		;1b84   ; la distancia - la distancia del mas cercano
	pop hl			;1b86   ; HL otra vez: el mas cercano
	jr nc,el_mas_cercano_2		;1b87   ; no: adelante, a 0x1B90
	ld (08edfh),iy		;1b89   ; guarda el mas cercano
	ld (08ee1h),hl		;1b8d   ; guarda la distancia del mas cercano
el_mas_cercano_2:
	ld de,00022h		;1b90   ; 34: una fila mas, y vuelve las dos columnas
	add iy,de		;1b93   ; IY, 34 mas: a lo que sigue
	pop bc			;1b95   ; BC otra vez, como en 0x1B73
	djnz el_mas_cercano_1		;1b96   ; repite desde 0x1B73, B vueltas: A cuanto esta, sumando X e Y
	ret			;1b98   ; fin de el_mas_cercano
altura_del_salto:		; Separa al jugador de su sombra
	ld de,00cf3h		;1b99   ; las posturas de la primera parte
	ld a,(08ebbh)		;1b9c   ; que parte es
	cp 001h		;1b9f   ; que parte es: 1?
	jr z,altura_del_salto_1		;1ba1   ; si: adelante, a 0x1BA6: tipo
	ld de,00d07h		;1ba3   ; las posturas de la segunda
altura_del_salto_1:
	ld l,(ix+00bh)		;1ba6   ; tipo
	ld h,000h		;1ba9   ; H a cero, para multiplicar solo L
	add hl,hl			;1bab   ; x 2: tipo
	add hl,de			;1bac   ; HL + las posturas de la segunda
	ld e,(hl)			;1bad   ; E, byte bajo: postura
	inc hl			;1bae   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;1baf   ; D, byte alto: postura
	ld l,(ix+00ah)		;1bb0   ; postura
	ld h,000h		;1bb3   ; H a cero, para multiplicar solo L
	add hl,hl			;1bb5   ; x 2: postura
	add hl,de			;1bb6   ; HL + DE
	ld e,(hl)			;1bb7   ; E, byte bajo de la direccion leida
	inc hl			;1bb8   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;1bb9   ; D, byte alto de la direccion leida
	res 7,d		;1bba   ; quita el bit 7 de D
	ld hl,00008h		;1bbc   ; 8: a lo que se suma
	add hl,de			;1bbf   ; 8: a lo que se suma + DE
	ld e,020h		;1bc0
	ld a,(ix+00ah)		;1bc2   ; postura
	cp 016h		;1bc5   ; postura: 0x16?
	jr z,altura_del_salto_2		;1bc7   ; si: adelante, a 0x1BD0: altura
	cp 017h		;1bc9   ; postura: 0x17?
	jr z,altura_del_salto_2		;1bcb   ; si: adelante, a 0x1BD0: altura
	jp altura_del_salto_3		;1bcd   ; adelante, a 0x1BD2: altura
altura_del_salto_2:
	ld e,028h		;1bd0
altura_del_salto_3:
	ld a,e			;1bd2
	add a,(ix+013h)		;1bd3   ; altura
	neg		;1bd6   ; A, con el signo cambiado
	ld (hl),a			;1bd8   ; lo guarda donde apunta HL: altura
	ret			;1bd9   ; fin de altura_del_salto
direcciones_del_mando:		; B y C, hacia donde apunta
	ld bc,00000h		;1bda
	bit 3,a		;1bdd   ; bit 3 de A?
	jr z,direcciones_del_mando_1		;1bdf   ; no: adelante, a 0x1BE7: pone la marca: mira a la izquierda
	ld c,010h		;1be1
	res 2,(ix+001h)		;1be3   ; quita la marca: mira a la izquierda
direcciones_del_mando_1:
	bit 2,a		;1be7   ; bit 2 de A?
	jr z,direcciones_del_mando_2		;1be9   ; no: adelante, a 0x1BF1: 240 vueltas
	ld c,0f0h		;1beb
	set 2,(ix+001h)		;1bed   ; pone la marca: mira a la izquierda
direcciones_del_mando_2:
	bit 0,a		;1bf1   ; bit 0 de A?
	jr z,direcciones_del_mando_3		;1bf3   ; no: adelante, a 0x1BF7: 16 vueltas
	ld b,0f0h		;1bf5   ; 240 vueltas
direcciones_del_mando_3:
	bit 1,a		;1bf7   ; bit 1 de A?
	jr z,direcciones_del_mando_4		;1bf9   ; no: adelante, a 0x1BFD: velocidad del balon en X
	ld b,010h		;1bfb   ; 16 vueltas
direcciones_del_mando_4:
	ld a,c			;1bfd
	ld (08e8ah),a		;1bfe   ; guarda velocidad del balon en X
	ld a,b			;1c01   ; 16 vueltas, a A
	ld (08e8bh),a		;1c02   ; guarda velocidad del balon en Y
	ret			;1c05   ; fin de direcciones_del_mando
distancias_a_los_suyos:		; A cada companero: de que lado y a cuanto
	ld b,005h		;1c06   ; 5 vueltas
	ld hl,08ee3h		;1c08   ; las distancias a los suyos
distancias_a_los_suyos_1:
	push bc			;1c0b   ; guarda BC mientras llama a apunta_uno
	ld a,(ix+00bh)		;1c0c   ; tipo
	cp (iy+00bh)		;1c0f   ; tipo
	jr z,distancias_a_los_suyos_2		;1c12   ; si: adelante, a 0x1C17
	call apunta_uno		;1c14   ; su ficha, el lado y la distancia
distancias_a_los_suyos_2:
	ld de,00022h		;1c17   ; 34: una fila mas, y vuelve las dos columnas
	add iy,de		;1c1a   ; IY, 34 mas: a lo que sigue
	pop bc			;1c1c   ; BC otra vez, como en 0x1C0B
	djnz distancias_a_los_suyos_1		;1c1d   ; repite desde 0x1C0B, 5 vueltas: tipo
	ret			;1c1f   ; fin de distancias_a_los_suyos
apunta_uno:		; Su ficha, el lado y la distancia
	push iy		;1c20   ; IY pasa a BC
	pop bc			;1c22   ; y ya esta en BC
	ld (hl),c			;1c23
	inc hl			;1c24   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;1c25
	inc hl			;1c26   ; HL al byte siguiente, para la proxima
	push hl			;1c27   ; guarda HL mientras llama a resta_x
	ld e,(ix+00eh)		;1c28   ; X
	ld d,(ix+00fh)		;1c2b   ; X, byte alto
	ld l,(iy+00eh)		;1c2e   ; X
	ld h,(iy+00fh)		;1c31   ; X, byte alto
	call resta_x		;1c34   ; compara HL y DE
	ex de,hl			;1c37   ; HL pasa a DE: compara HL y DE
	pop hl			;1c38   ; HL otra vez, como en 0x1C27
	ld (hl),001h		;1c39
	jr nc,apunta_uno_1		;1c3b   ; no: adelante, a 0x1C3F
	ld (hl),0ffh		;1c3d
apunta_uno_1:
	inc hl			;1c3f   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;1c40
	inc hl			;1c41   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;1c42
	inc hl			;1c43   ; HL al byte siguiente, para la proxima
	push hl			;1c44   ; guarda HL mientras llama a resta_x
	ld e,(ix+00ch)		;1c45   ; Y
	ld d,(ix+00dh)		;1c48   ; Y, byte alto
	ld l,(iy+00ch)		;1c4b   ; Y
	ld h,(iy+00dh)		;1c4e   ; Y, byte alto
	call resta_x		;1c51   ; compara HL y DE
	ex de,hl			;1c54   ; HL pasa a DE: compara HL y DE
	pop hl			;1c55   ; HL otra vez, como en 0x1C44
	ld (hl),001h		;1c56
	jr nc,apunta_uno_2		;1c58   ; no: adelante, a 0x1C5C
	ld (hl),0ffh		;1c5a
apunta_uno_2:
	inc hl			;1c5c   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;1c5d
	inc hl			;1c5e   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;1c5f
	inc hl			;1c60   ; HL al byte siguiente, para la proxima
	ret			;1c61   ; fin de apunta_uno
signos_del_mando:		; C, el lado en X; B, el lado en Y
	and 00fh		;1c62   ; A: solo los bits de 0x0F
	cp 001h		;1c64   ; 1?
	jr nz,signos_del_mando_1		;1c66   ; no: adelante, a 0x1C6D
	ld c,000h		;1c68
	ld b,0ffh		;1c6a
	ret			;1c6c   ; fin de signos_del_mando
signos_del_mando_1:
	cp 009h		;1c6d   ; 9?
	jr nz,signos_del_mando_2		;1c6f   ; no: adelante, a 0x1C76
	ld c,001h		;1c71
	ld b,0ffh		;1c73
	ret			;1c75   ; fin de signos_del_mando
signos_del_mando_2:
	cp 008h		;1c76   ; 8?
	jr nz,signos_del_mando_3		;1c78   ; no: adelante, a 0x1C7F
	ld c,001h		;1c7a
	ld b,000h		;1c7c
	ret			;1c7e   ; fin de signos_del_mando
signos_del_mando_3:
	cp 00ah		;1c7f   ; 0x0A?
	jr nz,signos_del_mando_4		;1c81   ; no: adelante, a 0x1C88
	ld c,001h		;1c83
	ld b,001h		;1c85
	ret			;1c87   ; fin de signos_del_mando
signos_del_mando_4:
	cp 002h		;1c88   ; 2?
	jr nz,signos_del_mando_5		;1c8a   ; no: adelante, a 0x1C91
	ld c,000h		;1c8c
	ld b,001h		;1c8e
	ret			;1c90   ; fin de signos_del_mando
signos_del_mando_5:
	cp 006h		;1c91   ; 6?
	jr nz,signos_del_mando_6		;1c93   ; no: adelante, a 0x1C9A
	ld c,0ffh		;1c95
	ld b,001h		;1c97
	ret			;1c99   ; fin de signos_del_mando
signos_del_mando_6:
	cp 004h		;1c9a   ; 4?
	jr nz,signos_del_mando_7		;1c9c   ; no: adelante, a 0x1CA3: 255 vueltas
	ld c,0ffh		;1c9e
	ld b,000h		;1ca0
	ret			;1ca2   ; fin de signos_del_mando
signos_del_mando_7:
	ld c,0ffh		;1ca3
	ld b,0ffh		;1ca5   ; 255 vueltas
	ret			;1ca7   ; fin de signos_del_mando
busca_companero:		; El mas cercano en la direccion del mando
	push af			;1ca8   ; guarda A y banderas mientras llama a direcciones_del_mando
	call direcciones_del_mando		;1ca9   ; B y C, hacia donde apunta
	pop af			;1cac   ; A y banderas otra vez: C, el lado en X
	call signos_del_mando		;1cad   ; C, el lado en X
	ld (08f03h),bc		;1cb0   ; guarda hacia donde apunta el mando
	call distancias_a_los_suyos		;1cb4   ; A cada companero
	ld b,004h		;1cb7   ; 4 vueltas
	ld iy,08ee3h		;1cb9   ; las distancias a los suyos
	ld hl,0ffffh		;1cbd
	ld (08f05h),hl		;1cc0   ; guarda la distancia del elegido
busca_companero_1:
	push bc			;1cc3   ; guarda BC mientras llama a resta_x
	ld bc,(08f03h)		;1cc4   ; hacia donde apunta el mando
	ld l,000h		;1cc8
	xor a			;1cca   ; A a cero, y sin acarreo
	or c			;1ccb   ; A, junto con hacia donde apunta el mando
	jr z,busca_companero_2		;1ccc   ; si: adelante, a 0x1CD5: a que lado queda, en Y
	inc l			;1cce
	ld a,(iy+002h)		;1ccf   ; a que lado queda, en X
	cp c			;1cd2   ; a que lado queda, en X, contra hacia donde apunta el mando, byte bajo
	jr nz,busca_companero_6		;1cd3   ; no: adelante, a 0x1D1E
busca_companero_2:
	xor a			;1cd5   ; A a cero, y sin acarreo
	or b			;1cd6   ; A, junto con hacia donde apunta el mando
	jr z,busca_companero_3		;1cd7   ; si: adelante, a 0x1CE0: a cuanto, en X
	inc l			;1cd9
	ld a,(iy+005h)		;1cda   ; a que lado queda, en Y
	cp b			;1cdd   ; a que lado queda, en Y, contra hacia donde apunta el mando, byte alto
	jr nz,busca_companero_6		;1cde   ; no: adelante, a 0x1D1E
busca_companero_3:
	ld a,l			;1ce0
	cp 002h		;1ce1   ; 2?
	jr nc,busca_companero_4		;1ce3   ; no: adelante, a 0x1CF7: a cuanto, en X
	ld l,(iy+003h)		;1ce5   ; a cuanto, en X
	ld h,(iy+004h)		;1ce8   ; a cuanto en X, byte alto
	xor a			;1ceb   ; A a cero, y sin acarreo
	or c			;1cec   ; A, junto con hacia donde apunta el mando
	jr z,busca_companero_5		;1ced   ; si: adelante, a 0x1D06: la distancia del elegido
	ld l,(iy+006h)		;1cef   ; a cuanto, en Y
	ld h,(iy+007h)		;1cf2   ; a cuanto en Y, byte alto
	jr busca_companero_5		;1cf5   ; adelante, a 0x1D06: la distancia del elegido
busca_companero_4:
	ld l,(iy+003h)		;1cf7   ; a cuanto, en X
	ld h,(iy+004h)		;1cfa   ; a cuanto en X, byte alto
	ld e,(iy+006h)		;1cfd   ; a cuanto, en Y
	ld d,(iy+007h)		;1d00   ; a cuanto en Y, byte alto
	call resta_x		;1d03   ; compara HL y DE
busca_companero_5:
	ld de,(08f05h)		;1d06   ; la distancia del elegido
	or a			;1d0a   ; sin acarreo
	push hl			;1d0b   ; guarda HL: hace falta para otra cosa (la distancia del elegido)
	sbc hl,de		;1d0c   ; HL - la distancia del elegido
	pop hl			;1d0e   ; HL otra vez: la distancia del elegido
	jr nc,busca_companero_6		;1d0f   ; no: adelante, a 0x1D1E
	ld (08f05h),hl		;1d11   ; guarda la distancia del elegido
	ld e,(iy+000h)		;1d14   ; su ficha
	ld d,(iy+001h)		;1d17   ; su ficha, byte alto
	ld (08f07h),de		;1d1a   ; guarda a quien se la pasa
busca_companero_6:
	ld de,00008h		;1d1e   ; 8: para sumarlo
	add iy,de		;1d21   ; IY, 8 mas: a lo que sigue
	pop bc			;1d23   ; BC otra vez, como en 0x1CC3
	djnz busca_companero_1		;1d24   ; repite desde 0x1CC3, 4 vueltas: hacia donde apunta el mando
	ret			;1d26   ; fin de busca_companero
desde_lejos:		; Acarreo si tira desde su propio campo
	ld a,(ix+00bh)		;1d27   ; tipo
	cp 005h		;1d2a   ; tipo: 5?
	jr nc,desde_lejos_1		;1d2c   ; no: adelante, a 0x1D32: acarreo si esta a la izquierda del centro
	call campo_izquierdo		;1d2e   ; acarreo si esta a la izquierda del centro
	ret			;1d31   ; fin de desde_lejos
desde_lejos_1:
	call campo_izquierdo		;1d32   ; acarreo si esta a la izquierda del centro
	ccf			;1d35   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;1d36   ; sale con el acarreo del reves de desde_lejos
campo_izquierdo:		; Acarreo si esta a la izquierda del centro
	ld l,(ix+00eh)		;1d37   ; X
	ld h,(ix+00fh)		;1d3a   ; X, byte alto
	ld de,0000ch		;1d3d   ; 12: para sumarlo
	add hl,de			;1d40   ; HL + 12: para sumarlo
	ld de,00490h		;1d41   ; 1168: para restarlo
	or a			;1d44   ; sin acarreo, para restar bien
	sbc hl,de		;1d45   ; 12: para sumarlo - 1168: para restarlo
	ret			;1d47   ; fin de campo_izquierdo
mitad_de_arriba:		; Acarreo si esta en la mitad de arriba
	ld l,(ix+00ch)		;1d48   ; Y
	ld h,(ix+00dh)		;1d4b   ; Y, byte alto
	ld de,00160h		;1d4e   ; 352: para restarlo
	or a			;1d51   ; sin acarreo, para restar bien
	sbc hl,de		;1d52   ; HL - 352: para restarlo
	ret			;1d54   ; fin de mitad_de_arriba
dentro_a_lo_ancho:		; Acarreo si esta entre las dos bandas
	ld l,(ix+00ch)		;1d55   ; Y
	ld h,(ix+00dh)		;1d58   ; Y, byte alto
	ld de,00118h		;1d5b   ; 280: para restarlo
	or a			;1d5e   ; sin acarreo
	push hl			;1d5f   ; guarda HL: hace falta para otra cosa
	sbc hl,de		;1d60   ; HL - 280: para restarlo
	pop hl			;1d62   ; HL otra vez, como en 0x1D5F
	ret c			;1d63   ; sale de dentro_a_lo_ancho si hay acarreo
	ld de,001a8h		;1d64   ; 424: para restarlo
	or a			;1d67   ; sin acarreo, para restar bien
	sbc hl,de		;1d68   ; HL - 424: para restarlo
	ccf			;1d6a   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;1d6b   ; sale con el acarreo del reves de dentro_a_lo_ancho
postura_de_tiro_1:		; Segun desde donde tira el equipo 1
	ld a,010h		;1d6c
	ld l,(ix+00eh)		;1d6e   ; X
	ld h,(ix+00fh)		;1d71   ; X, byte alto
	ld de,0052eh		;1d74   ; 1326: para restarlo
	or a			;1d77   ; sin acarreo, para restar bien
	sbc hl,de		;1d78   ; HL - 1326: para restarlo
	ret c			;1d7a   ; sale de postura_de_tiro_1 si hay acarreo
	ld a,0d0h		;1d7b
	call mitad_de_arriba		;1d7d   ; acarreo si esta en la mitad de arriba
	ret c			;1d80   ; sale de postura_de_tiro_1 si mitad_de_arriba vuelve con C
	ld a,0a0h		;1d81
	ret			;1d83   ; fin de postura_de_tiro_1
postura_de_tiro_2:		; Segun desde donde tira el equipo 2
	ld a,011h		;1d84
	ld l,(ix+00eh)		;1d86   ; X
	ld h,(ix+00fh)		;1d89   ; X, byte alto
	ld de,003eeh		;1d8c   ; 1006: para restarlo
	or a			;1d8f   ; sin acarreo, para restar bien
	sbc hl,de		;1d90   ; HL - 1006: para restarlo
	ret nc			;1d92   ; sale de postura_de_tiro_2 si no hay acarreo
	ld a,0d1h		;1d93
	call mitad_de_arriba		;1d95   ; acarreo si esta en la mitad de arriba
	ret c			;1d98   ; sale de postura_de_tiro_2 si mitad_de_arriba vuelve con C
	ld a,0a1h		;1d99
	ret			;1d9b   ; fin de postura_de_tiro_2
soy_el_mas_cercano:		; Z si es el del equipo que esta mas cerca del balon
	push ix		;1d9c   ; guarda IX mientras llama a el_mas_cercano
	ld ix,08e82h		;1d9e   ; la ficha del balon
	ld b,005h		;1da2   ; cuantos: 5
	call el_mas_cercano		;1da4   ; la ficha de IY en adelante que esta mas cerca
	pop ix		;1da7   ; IX otra vez: el mas cercano
	ld hl,(08edfh)		;1da9   ; el mas cercano
	push ix		;1dac   ; IX pasa a DE
	pop de			;1dae   ; y ya esta en DE
	or a			;1daf   ; sin acarreo, para restar bien
	sbc hl,de		;1db0   ; el mas cercano - DE
	ret			;1db2   ; fin de soy_el_mas_cercano
va_a_por_el_balon:		; Con el mando, si se esta jugando
	ld b,000h		;1db3
	ld a,(08eadh)		;1db5   ; en que esta el juego
	cp 001h		;1db8   ; en que esta el juego: se juega?
	jr nz,va_a_por_el_balon_1		;1dba   ; no: adelante, a 0x1DBE: si vale el mando
	ld b,0ffh		;1dbc
va_a_por_el_balon_1:
	ld a,b			;1dbe
	ld (08ec1h),a		;1dbf   ; guarda si vale el mando
	ld de,(08e8eh)		;1dc2   ; Y del balon
	ld bc,(08e90h)		;1dc6   ; X del balon
va_a:		; Hacia la Y de DE y la X de BC
	ld (ix+01ah),e		;1dca   ; guarda Y a la que va
	ld (ix+01bh),d		;1dcd   ; guarda Y a la que va, byte alto
	ld (ix+016h),c		;1dd0   ; guarda X a la que va
	ld (ix+017h),b		;1dd3   ; guarda X a la que va, byte alto
anda:		; Un paso, y la postura que toca
	call paso_de_ocho		;1dd6   ; ocho puntos por imagen
	ld a,(ix+003h)		;1dd9   ; estado
	cp 002h		;1ddc   ; estado: 2?
	jr z,anda_con_el_balon		;1dde   ; si: lo mismo, botando
	call decide_y_anda		;1de0   ; el mando, si lo lleva una persona
	push af			;1de3   ; guarda A y banderas mientras llama a mira_al_balon y anima_segun_lado
	ld iy,00c5fh		;1de4   ; quieto, a la derecha
	jr c,anda_1		;1de8   ; si: adelante, a 0x1DEE: se vuelve hacia el lado del balon
	ld iy,00c59h		;1dea   ; anda, a la derecha
anda_1:
	call mira_al_balon		;1dee   ; se vuelve hacia el lado del balon
	call anima_segun_lado		;1df1   ; tres bytes mas alla si mira a la izquierda
	pop af			;1df4   ; A y banderas otra vez, como en 0x1DE3
	ret			;1df5   ; fin de anda
anda_con_el_balon:		; Lo mismo, botando; y suena el bote
	call decide_y_anda		;1df6   ; el mando, si lo lleva una persona
	push af			;1df9   ; guarda A y banderas mientras llama a anima_segun_lado
	ld iy,00c65h		;1dfa   ; bota parado, a la derecha
	jr c,anda_con_el_balon_1		;1dfe   ; si: adelante, a 0x1E04: tres bytes mas alla si mira a la izquierda
	ld iy,00c53h		;1e00   ; anda con el balon, a la derecha
anda_con_el_balon_1:
	call anima_segun_lado		;1e04   ; tres bytes mas alla si mira a la izquierda
	ld a,(ix+00ah)		;1e07   ; postura
	cp 00ah		;1e0a   ; postura: 0x0A?
	jr z,anda_con_el_balon_2		;1e0c   ; si: adelante, a 0x1E1C: el bote
	cp 00eh		;1e0e   ; postura: 0x0E?
	jr z,anda_con_el_balon_2		;1e10   ; si: adelante, a 0x1E1C: el bote
	cp 026h		;1e12   ; postura: 0x26?
	jr z,anda_con_el_balon_2		;1e14   ; si: adelante, a 0x1E1C: el bote
	cp 02ah		;1e16   ; postura: 0x2A?
	jr z,anda_con_el_balon_2		;1e18   ; si: adelante, a 0x1E1C: el bote
	pop af			;1e1a   ; A y banderas otra vez, como en 0x1DF9
	ret			;1e1b   ; fin de anda_con_el_balon
anda_con_el_balon_2:
	ld a,001h		;1e1c   ; en que canal: 1
	ld hl,099e7h		;1e1e   ; el bote
	call pon_canal		;1e21   ; la partitura HL en el canal A
	pop af			;1e24   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;1e25   ; fin de anda_con_el_balon
alcanza_el_balon:		; Acarreo si lo toca
	xor a			;1e26   ; A a cero, para el margen para alcanzar el balon
	ld (08f09h),a		;1e27   ; guarda el margen para alcanzar el balon
	ld iy,08e82h		;1e2a   ; la ficha del balon
	call toca_el_balon		;1e2e   ; acarreo si lo alcanza
	ret			;1e31   ; fin de alcanza_el_balon
alcanza_el_balon_ajeno:		; Lo mismo, con mas margen
	ld a,020h		;1e32   ; 0x20, para el margen para alcanzar el balon
	ld (08f09h),a		;1e34   ; guarda el margen para alcanzar el balon
	ld hl,(08e90h)		;1e37   ; X del balon
	push hl			;1e3a   ; guarda HL mientras llama a toca_el_balon
	ld de,0fff0h		;1e3b   ; 16 menos, al sumarlo
	add hl,de			;1e3e   ; X del balon + 16 menos, al sumarlo
	ld (08e90h),hl		;1e3f   ; guarda X del balon
	ld iy,08e82h		;1e42   ; la ficha del balon
	call toca_el_balon		;1e46   ; acarreo si lo alcanza
	pop hl			;1e49   ; HL otra vez: X del balon
	ld (08e90h),hl		;1e4a   ; guarda X del balon
	ret			;1e4d   ; fin de alcanza_el_balon_ajeno
no:		; Sin acarreo
	or a			;1e4e   ; sin acarreo; Z si A es cero
	ret			;1e4f   ; fin de no
si_:		; Con acarreo
	scf			;1e50   ; acarreo: si_ dice que no
	ret			;1e51   ; sale con acarreo de si_
toca_en_el_salto:		; Quien da al balon en el salto entre dos
	or a			;1e52   ; A es cero?
	jr z,toca_en_el_salto_1		;1e53   ; si: adelante, a 0x1E5D: un byte que nadie escribe
	cp 001h		;1e55   ; 1?
	jr z,toca_en_el_salto_3		;1e57   ; si: adelante, a 0x1E8A: el mando del 1
	cp 002h		;1e59   ; 2?
	jr z,toca_en_el_salto_4		;1e5b   ; si: adelante, a 0x1E90: el mando del 2
toca_en_el_salto_1:
	ld a,(08c3dh)		;1e5d   ; un byte que nadie escribe
	cp 002h		;1e60   ; 0x8C3D no la escribe nadie: nunca vale 2
	jr z,toca_en_el_salto_2		;1e62   ; si: adelante, a 0x1E80: altura
	ld a,(ix+013h)		;1e64   ; altura
	cp 004h		;1e67   ; altura: 4?
	jp c,no		;1e69   ; si: sin acarreo
	call azar		;1e6c   ; un numero al azar en A
	ld de,(08c3eh)		;1e6f   ; la dificultad
	cp e			;1e73   ; numero al azar, contra la dificultad, byte bajo
	jr c,toca_en_el_salto_2		;1e74   ; si: adelante, a 0x1E80: altura
	ld a,(ix+013h)		;1e76   ; altura
	cp 004h		;1e79   ; altura: 4?
	jr nz,toca_en_el_salto_2		;1e7b   ; no: adelante, a 0x1E80: altura
	jp si_		;1e7d   ; con acarreo
toca_en_el_salto_2:
	ld a,(ix+013h)		;1e80   ; altura
	cp 008h		;1e83   ; altura: 8?
	jr c,no		;1e85   ; si: sin acarreo
	jp si_		;1e87   ; con acarreo
toca_en_el_salto_3:
	ld a,(08c34h)		;1e8a   ; el mando del 1
	jp toca_en_el_salto_5		;1e8d   ; adelante, a 0x1E93
toca_en_el_salto_4:
	ld a,(08c35h)		;1e90   ; el mando del 2
toca_en_el_salto_5:
	bit 4,a		;1e93   ; disparo?
	jr z,no		;1e95   ; no: sin acarreo
	jp si_		;1e97   ; con acarreo
corta_el_pase:		; Decide si salta a por un pase del otro equipo
	or a			;1e9a   ; A es cero?
	jr z,corta_el_pase_1		;1e9b   ; si: adelante, a 0x1EA5: un numero al azar en A
	cp 001h		;1e9d   ; 1?
	jr z,corta_el_pase_3		;1e9f   ; si: adelante, a 0x1EC1: el mando del 1, en la imagen anterior
	cp 002h		;1ea1   ; 2?
	jr z,corta_el_pase_4		;1ea3   ; si: adelante, a 0x1ED4: el mando del 2, en la imagen anterior
corta_el_pase_1:
	call azar		;1ea5   ; un numero al azar en A
	ld de,(08c3eh)		;1ea8   ; la dificultad
	cp e			;1eac   ; numero al azar, contra la dificultad, byte bajo
	jr c,corta_el_pase_2		;1ead   ; si: adelante, a 0x1EB1: acarreo si lo toca
	jr no		;1eaf   ; sin acarreo
corta_el_pase_2:
	call alcanza_el_balon		;1eb1   ; acarreo si lo toca
	jr nc,no		;1eb4   ; no: sin acarreo
	call azar		;1eb6   ; un numero al azar en A
	cp 064h		;1eb9   ; numero al azar: 0x64?
	jp nc,no		;1ebb   ; no: sin acarreo
	jp si_		;1ebe   ; con acarreo
corta_el_pase_3:
	ld a,(08c36h)		;1ec1   ; el mando del 1, en la imagen anterior
	bit 4,a		;1ec4   ; disparo?
	jp nz,no		;1ec6   ; si: sin acarreo
	ld a,(08c34h)		;1ec9   ; el mando del 1
	bit 4,a		;1ecc   ; disparo?
	jp z,no		;1ece   ; no: sin acarreo
	jp si_		;1ed1   ; con acarreo
corta_el_pase_4:
	ld a,(08c37h)		;1ed4   ; el mando del 2, en la imagen anterior
	bit 4,a		;1ed7   ; disparo?
	jp nz,no		;1ed9   ; si: sin acarreo
	ld a,(08c35h)		;1edc   ; el mando del 2
	bit 4,a		;1edf   ; disparo?
	jp z,no		;1ee1   ; no: sin acarreo
	jp si_		;1ee4   ; con acarreo
quiere_tirar:		; Decide si salta para tirar
	or a			;1ee7   ; A es cero?
	jr z,quiere_tirar_1		;1ee8   ; si: adelante, a 0x1EF2: acarreo si esta a menos de 24 puntos
	cp 001h		;1eea   ; 1?
	jr z,quiere_tirar_3		;1eec   ; si: adelante, a 0x1F27: el mando del 1
	cp 002h		;1eee   ; 2?
	jr z,quiere_tirar_4		;1ef0   ; si: adelante, a 0x1F34: el mando del 2
quiere_tirar_1:
	call bajo_el_aro		;1ef2   ; acarreo si esta a menos de 24 puntos de la canasta
	ret c			;1ef5   ; sale de quiere_tirar si bajo_el_aro vuelve con C
	call cerca_por_el_fondo		;1ef6   ; acarreo si esta casi debajo y en la misma linea
	ret c			;1ef9   ; sale de quiere_tirar si cerca_por_el_fondo vuelve con C
	ld a,(08ebch)		;1efa   ; los minutos
	or a			;1efd   ; los minutos: es cero?
	jr nz,quiere_tirar_2		;1efe   ; no: adelante, a 0x1F08: lo que queda de los treinta segundos
	ld a,(08ebdh)		;1f00   ; los segundos
	cp 00fh		;1f03   ; los segundos: 0x0F?
	jp c,si_		;1f05   ; si: con acarreo
quiere_tirar_2:
	ld a,(08ebeh)		;1f08   ; lo que queda de los treinta segundos
	cp 006h		;1f0b   ; lo que queda de los treinta segundos: 6?
	ret c			;1f0d   ; sale de quiere_tirar si es menor (lo que queda de los treinta segundos)
	ld a,(08eb1h)		;1f0e   ; pases que lleva el MSX
	ld bc,(08eb2h)		;1f11   ; pases que quiere dar antes de tirar
	cp c			;1f15   ; pases que lleva el MSX, contra pases que quiere dar antes de tirar
	jp c,no		;1f16   ; si: sin acarreo
	call en_que_campo		;1f19   ; 0 en el propio, 1 en el del contrario
	or a			;1f1c   ; el campo: es cero?
	jp nz,si_		;1f1d   ; no: con acarreo
	xor a			;1f20   ; A a cero, para pases que lleva el MSX
	ld (08eb1h),a		;1f21   ; guarda pases que lleva el MSX
	jp no		;1f24   ; sin acarreo
quiere_tirar_3:
	ld a,(08c34h)		;1f27   ; el mando del 1
	and 01fh		;1f2a   ; el mando del 1: solo los bits de 0x1F
	cp 010h		;1f2c   ; el mando del 1: 0x10?
	jp z,si_		;1f2e   ; si: con acarreo
	jp no		;1f31   ; sin acarreo
quiere_tirar_4:
	ld a,(08c35h)		;1f34   ; el mando del 2
	and 01fh		;1f37   ; el mando del 2: solo los bits de 0x1F
	cp 010h		;1f39   ; el mando del 2: 0x10?
	jp z,si_		;1f3b   ; si: con acarreo
	jp no		;1f3e   ; sin acarreo
quiere_pasar:		; Decide si pasa el balon
	or a			;1f41   ; A es cero?
	jr z,quiere_pasar_1		;1f42   ; si: adelante, a 0x1F4C: acarreo si hay otro del equipo bajo
	cp 001h		;1f44   ; 1?
	jr z,quiere_pasar_2		;1f46   ; si: adelante, a 0x1F66: el mando del 1
	cp 002h		;1f48   ; 2?
	jr z,quiere_pasar_3		;1f4a   ; si: adelante, a 0x1F71: el mando del 2
quiere_pasar_1:
	call companero_bajo_el_aro		;1f4c   ; acarreo si hay otro del equipo bajo la canasta
	ret c			;1f4f   ; sale de quiere_pasar si companero_bajo_el_aro vuelve con C
	inc (ix+006h)		;1f50   ; cuenta propia, uno mas
	ld a,(ix+006h)		;1f53   ; cuenta propia
	cp 010h		;1f56   ; cuenta propia: 0x10?
	jp c,no		;1f58   ; si: sin acarreo
	call azar		;1f5b   ; un numero al azar en A
	and 00fh		;1f5e   ; numero al azar: solo los bits de 0x0F
	ld (ix+006h),a		;1f60   ; guarda cuenta propia
	jp si_		;1f63   ; con acarreo
quiere_pasar_2:
	ld a,(08c34h)		;1f66   ; el mando del 1
	bit 4,a		;1f69   ; disparo?
	jp z,no		;1f6b   ; no: sin acarreo
	jp si_		;1f6e   ; con acarreo
quiere_pasar_3:
	ld a,(08c35h)		;1f71   ; el mando del 2
	bit 4,a		;1f74   ; disparo?
	jp z,no		;1f76   ; no: sin acarreo
	jp si_		;1f79   ; con acarreo
a_quien_pasa:		; Elige a quien, el MSX o el mando
	or a			;1f7c   ; A es cero?
	jr z,a_quien_saca_2		;1f7d   ; si: adelante, a 0x1FA5: la distancia del elegido
	cp 001h		;1f7f   ; 1?
	jr z,a_quien_saca_5		;1f81   ; si: adelante, a 0x1FE8: la ficha del primero del equipo 1
	cp 002h		;1f83   ; 2?
	jr z,a_quien_saca_7		;1f85   ; si: adelante, a 0x2005: la ficha del primero del equipo 1
	jr a_quien_saca_2		;1f87   ; adelante, a 0x1FA5: la distancia del elegido
a_quien_saca:		; Lo mismo, en un saque
	or a			;1f89   ; A es cero?
	jr z,a_quien_saca_1		;1f8a   ; si: adelante, a 0x1F94: cuenta de espera en el saque
	cp 001h		;1f8c   ; 1?
	jr z,a_quien_saca_5		;1f8e   ; si: adelante, a 0x1FE8: la ficha del primero del equipo 1
	cp 002h		;1f90   ; 2?
	jr z,a_quien_saca_7		;1f92   ; si: adelante, a 0x2005: la ficha del primero del equipo 1
a_quien_saca_1:
	ld a,(08f0ah)		;1f94   ; cuenta de espera en el saque
	inc a			;1f97   ; cuenta de espera en el saque + 1
	ld (08f0ah),a		;1f98   ; guarda cuenta de espera en el saque
	cp 014h		;1f9b   ; cuenta de espera en el saque: 0x14?
	jr nc,a_quien_saca_2		;1f9d   ; no: adelante, a 0x1FA5: la distancia del elegido
	ld a,0ffh		;1f9f   ; 0xFF, para 0xFF si no pasa a nadie
	ld (08f06h),a		;1fa1   ; guarda 0xFF si no pasa a nadie
	ret			;1fa4   ; fin de a_quien_saca
a_quien_saca_2:
	ld hl,00000h		;1fa5
	ld (08f05h),hl		;1fa8   ; guarda la distancia del elegido
	call companero_bajo_el_aro		;1fab   ; acarreo si hay otro del equipo bajo la canasta
	jr nc,a_quien_saca_3		;1fae   ; no: adelante, a 0x1FB7: un numero al azar en A
	ld hl,(08eb7h)		;1fb0   ; el companero bajo el aro
	ld (08f07h),hl		;1fb3   ; guarda a quien se la pasa
	ret			;1fb6   ; fin de a_quien_saca
a_quien_saca_3:
	call azar		;1fb7   ; un numero al azar en A
	and 003h		;1fba   ; numero al azar: solo los bits de 3
	ld e,a			;1fbc   ; numero al azar, a E
	call azar		;1fbd   ; un numero al azar en A
	and 001h		;1fc0   ; numero al azar: solo los bits de 1
	add a,e			;1fc2   ; numero al azar + E
	ld e,a			;1fc3
	ld d,005h		;1fc4
	ld a,(ix+00bh)		;1fc6   ; tipo
	cp 005h		;1fc9   ; tipo: 5?
	jr c,a_quien_saca_4		;1fcb   ; si: adelante, a 0x1FCF: a quien marca cada uno
	ld d,000h		;1fcd
a_quien_saca_4:
	ld a,e			;1fcf   ; cual para cuatro_bytes_de
	add a,d			;1fd0   ; cual + D
	ld de,00ccbh		;1fd1   ; a quien marca cada uno
	call cuatro_bytes_de		;1fd4   ; DE y BC, la entrada A de la tabla DE
	push ix		;1fd7   ; IX pasa a HL
	pop hl			;1fd9   ; y ya esta en HL
	or a			;1fda   ; sin acarreo, para restar bien
	sbc hl,de		;1fdb   ; HL - los dos primeros
	jr z,a_quien_saca_3		;1fdd   ; si: atras, a 0x1FB7: un numero al azar en A
	ld (08f07h),de		;1fdf   ; guarda a quien se la pasa
	ld hl,08eb1h		;1fe3   ; pases que lleva el MSX
	inc (hl)			;1fe6   ; pases que lleva el MSX + 1
	ret			;1fe7   ; fin de a_quien_saca
a_quien_saca_5:
	ld iy,08c62h		;1fe8   ; la ficha del primero del equipo 1
	ld a,(ix+00bh)		;1fec   ; tipo
	cp 005h		;1fef   ; tipo: 5?
	jr c,a_quien_saca_6		;1ff1   ; si: adelante, a 0x1FF7: el mando del 1
	ld iy,08d0ch		;1ff3   ; la ficha del primero del equipo 2
a_quien_saca_6:
	ld a,(08c34h)		;1ff7   ; el mando del 1
	bit 4,a		;1ffa   ; disparo?
	jp nz,busca_companero		;1ffc   ; si: el mas cercano en la direccion del mando
	ld a,0ffh		;1fff   ; 0xFF, para 0xFF si no pasa a nadie
	ld (08f06h),a		;2001   ; guarda 0xFF si no pasa a nadie
	ret			;2004   ; fin de a_quien_saca
a_quien_saca_7:
	ld iy,08c62h		;2005   ; la ficha del primero del equipo 1
	ld a,(ix+00bh)		;2009   ; tipo
	cp 005h		;200c   ; tipo: 5?
	jr c,a_quien_saca_8		;200e   ; si: adelante, a 0x2014: el mando del 2
	ld iy,08d0ch		;2010   ; la ficha del primero del equipo 2
a_quien_saca_8:
	ld a,(08c35h)		;2014   ; el mando del 2
	bit 4,a		;2017   ; disparo?
	jp nz,busca_companero		;2019   ; si: el mas cercano en la direccion del mando
	ld a,0ffh		;201c   ; 0xFF, para 0xFF si no pasa a nadie
	ld (08f06h),a		;201e   ; guarda 0xFF si no pasa a nadie
	ret			;2021   ; fin de a_quien_saca
suelta_el_tiro:		; Decide si suelta ya el balon
	or a			;2022   ; A es cero?
	jr z,suelta_el_tiro_1		;2023   ; si: adelante, a 0x202D: altura
	cp 001h		;2025   ; 1?
	jr z,suelta_el_tiro_2		;2027   ; si: adelante, a 0x2038: el mando del 1
	cp 002h		;2029   ; 2?
	jr z,suelta_el_tiro_3		;202b   ; si: adelante, a 0x2043: el mando del 2
suelta_el_tiro_1:
	ld a,(ix+013h)		;202d   ; altura
	cp 010h		;2030   ; altura: 0x10?
	jp c,no		;2032   ; si: sin acarreo
	jp si_		;2035   ; con acarreo
suelta_el_tiro_2:
	ld a,(08c34h)		;2038   ; el mando del 1
	bit 4,a		;203b   ; disparo?
	jp nz,si_		;203d   ; si: con acarreo
	jp no		;2040   ; sin acarreo
suelta_el_tiro_3:
	ld a,(08c35h)		;2043   ; el mando del 2
	bit 4,a		;2046   ; disparo?
	jp nz,si_		;2048   ; si: con acarreo
	jp no		;204b   ; sin acarreo
va_a_entrar:		; Los puntos que vale el tiro, y si entra
	ld (08each),a		;204e   ; quien tira: el MSX, el jugador 1 o el 2
	ld a,002h		;2051   ; 2, para los puntos del tiro
	ld (08eafh),a		;2053   ; guarda los puntos del tiro
	call es_de_tres		;2056   ; acarreo si el tiro vale tres
	jr nc,va_a_entrar_1		;2059   ; no: adelante, a 0x2060: si el tiro entra
	ld a,003h		;205b   ; 3, para los puntos del tiro
	ld (08eafh),a		;205d   ; guarda los puntos del tiro
va_a_entrar_1:
	xor a			;2060   ; A a cero, para si el tiro entra
	ld (08eaeh),a		;2061   ; guarda si el tiro entra
	call desde_lejos		;2064   ; acarreo si tira desde su propio campo
	jr nc,va_a_entrar_2		;2067   ; no: adelante, a 0x2075: un dato apartado
	call azar		;2069   ; un numero al azar en A
	cp 010h		;206c   ; 16 de cada 256: uno de cada dieciseis
	ret nc			;206e   ; sale de va_a_entrar si es mayor o igual (16 de cada 256: uno de cada dieciseis)
	ld a,001h		;206f   ; 1, para si el tiro entra
	ld (08eaeh),a		;2071   ; guarda si el tiro entra
	ret			;2074   ; fin de va_a_entrar
va_a_entrar_2:
	ld a,(08each)		;2075   ; un dato apartado
	or a			;2078   ; un dato apartado: es cero?
	jr z,va_a_entrar_3		;2079   ; si: adelante, a 0x2083: altura
	cp 001h		;207b   ; un dato apartado: 1?
	jr z,va_a_entrar_4		;207d   ; si: adelante, a 0x20B1: altura
	cp 002h		;207f   ; un dato apartado: 2?
	jr z,va_a_entrar_4		;2081   ; si: adelante, a 0x20B1: altura
va_a_entrar_3:
	ld a,(ix+013h)		;2083   ; altura
	cp 010h		;2086   ; el balon tiene que salir desde lo mas alto del salto
	ret c			;2088   ; sale de va_a_entrar si es menor (el balon tiene que salir desde lo mas)
	ld hl,(08c3eh)		;2089   ; la dificultad
	ld h,000h		;208c
	ld de,000c8h		;208e   ; 200: para sumarlo
	add hl,de			;2091   ; HL + 200: para sumarlo
	srl h		;2092   ; entre 2: la dificultad
	rr l		;2094   ; 200: para sumarlo, byte bajo: a la derecha, con el acarreo
	call azar		;2096   ; un numero al azar en A
	cp l			;2099   ; numero al azar, contra L
	ret nc			;209a   ; sale de va_a_entrar si es mayor o igual (un numero al azar en A)
	ld a,001h		;209b   ; 1, para si el tiro entra
	ld (08eaeh),a		;209d   ; guarda si el tiro entra
	ld a,(08eafh)		;20a0   ; los puntos del tiro
	cp 003h		;20a3   ; los puntos del tiro: 3?
	ret nz			;20a5   ; sale de va_a_entrar si no es igual (los puntos del tiro)
	call azar		;20a6   ; un numero al azar en A
	cp 096h		;20a9   ; 150 de cada 256
	ret c			;20ab   ; sale de va_a_entrar si es menor (150 de cada 256)
	xor a			;20ac   ; A a cero, para si el tiro entra
	ld (08eaeh),a		;20ad   ; guarda si el tiro entra
	ret			;20b0   ; fin de va_a_entrar
va_a_entrar_4:
	ld a,(ix+013h)		;20b1   ; altura
	cp 010h		;20b4   ; a una persona solo se le pide eso: soltarlo en lo mas alto
	ret c			;20b6   ; sale de va_a_entrar si es menor (a una persona solo se le pide eso)
	ld a,001h		;20b7   ; 1, para si el tiro entra
	ld (08eaeh),a		;20b9   ; guarda si el tiro entra
	ld a,(08eafh)		;20bc   ; los puntos del tiro
	cp 003h		;20bf   ; los puntos del tiro: 3?
	ret nz			;20c1   ; sale de va_a_entrar si no es igual (los puntos del tiro)
	call azar		;20c2   ; un numero al azar en A
	cp 096h		;20c5   ; 150 de cada 256
	ret c			;20c7   ; sale de va_a_entrar si es menor (150 de cada 256)
	xor a			;20c8   ; A a cero, para si el tiro entra
	ld (08eaeh),a		;20c9   ; guarda si el tiro entra
	ret			;20cc   ; fin de va_a_entrar
empieza_el_libre:		; Decide si empieza el tiro libre
	or a			;20cd   ; A es cero?
	jr z,empieza_el_libre_1		;20ce   ; si: adelante, a 0x20D8: cuenta antes de cada tiro libre
	cp 001h		;20d0   ; 1?
	jr z,empieza_el_libre_2		;20d2   ; si: adelante, a 0x20E7: el mando del 1
	cp 002h		;20d4   ; 2?
	jr z,empieza_el_libre_3		;20d6   ; si: adelante, a 0x20F2: el mando del 2
empieza_el_libre_1:
	ld hl,08ec0h		;20d8   ; cuenta antes de cada tiro libre
	inc (hl)			;20db   ; cuenta antes de cada tiro libre + 1
	ld a,(hl)			;20dc   ; lee cuenta antes de cada tiro libre
	cp 00ah		;20dd   ; cuenta antes de cada tiro libre: 0x0A?
	jp c,no		;20df   ; si: sin acarreo
	ld (hl),000h		;20e2   ; 0, en cuenta antes de cada tiro libre
	jp si_		;20e4   ; con acarreo
empieza_el_libre_2:
	ld a,(08c34h)		;20e7   ; el mando del 1
	bit 4,a		;20ea   ; disparo?
	jp z,no		;20ec   ; no: sin acarreo
	jp si_		;20ef   ; con acarreo
empieza_el_libre_3:
	ld a,(08c35h)		;20f2   ; el mando del 2
	bit 4,a		;20f5   ; disparo?
	jp z,no		;20f7   ; no: sin acarreo
	jp si_		;20fa   ; con acarreo
suelta_el_libre:		; Decide si suelta el tiro libre
	or a			;20fd   ; A es cero?
	jr z,suelta_el_libre_1		;20fe   ; si: adelante, a 0x2108: cuenta
	cp 001h		;2100   ; 1?
	jr z,empieza_el_libre_2		;2102   ; si: atras, a 0x20E7: el mando del 1
	cp 002h		;2104   ; 2?
	jr z,empieza_el_libre_3		;2106   ; si: atras, a 0x20F2: el mando del 2
suelta_el_libre_1:
	ld a,(ix+005h)		;2108   ; cuenta
	cp 002h		;210b   ; cuenta: 2?
	jp nz,no		;210d   ; no: sin acarreo
	ld hl,(08c3eh)		;2110   ; la dificultad
	ld h,000h		;2113
	ld de,000c8h		;2115   ; 200: para sumarlo
	add hl,de			;2118   ; HL + 200: para sumarlo
	srl h		;2119   ; entre 2: la dificultad
	rr l		;211b   ; 200: para sumarlo, byte bajo: a la derecha, con el acarreo
	call azar		;211d   ; un numero al azar en A
	cp l			;2120   ; numero al azar, contra L
	ret			;2121   ; sale con las banderas de esa comparacion de suelta_el_libre
intenta_robar:		; El MSX, segun la dificultad
	or a			;2122   ; A es cero?
	jr z,intenta_robar_1		;2123   ; si: adelante, a 0x212F: un numero al azar en A
	cp 001h		;2125   ; 1?
	jp z,no		;2127   ; si: sin acarreo
	cp 002h		;212a   ; 2?
	jp z,no		;212c   ; si: sin acarreo
intenta_robar_1:
	call azar		;212f   ; un numero al azar en A
	ld de,(08c3eh)		;2132   ; la dificultad
	cp e			;2136   ; numero al azar, contra la dificultad, byte bajo
	ret			;2137   ; sale con las banderas de esa comparacion de intenta_robar
quiere_robar:		; El jugador, con el boton recien pulsado
	or a			;2138   ; A es cero?
	jp z,quiere_robar_1		;2139   ; si: adelante, a 0x2144: sin acarreo
	cp 001h		;213c   ; 1?
	jr z,quiere_robar_2		;213e   ; si: adelante, a 0x2147: el mando del 1, en la imagen anterior
	cp 002h		;2140   ; 2?
	jr z,quiere_robar_3		;2142   ; si: adelante, a 0x215A: el mando del 2, en la imagen anterior
quiere_robar_1:
	jp no		;2144   ; sin acarreo
quiere_robar_2:
	ld a,(08c36h)		;2147   ; el mando del 1, en la imagen anterior
	bit 4,a		;214a   ; disparo?
	jp nz,no		;214c   ; si: sin acarreo
	ld a,(08c34h)		;214f   ; el mando del 1
	bit 4,a		;2152   ; disparo?
	jp z,no		;2154   ; no: sin acarreo
	jp si_		;2157   ; con acarreo
quiere_robar_3:
	ld a,(08c37h)		;215a   ; el mando del 2, en la imagen anterior
	bit 4,a		;215d   ; disparo?
	jp nz,no		;215f   ; si: sin acarreo
	ld a,(08c35h)		;2162   ; el mando del 2
	bit 4,a		;2165   ; disparo?
	jp z,no		;2167   ; no: sin acarreo
	jp si_		;216a   ; con acarreo
que_defienda_solo:		; Acarreo si lo lleva el MSX
	or a			;216d   ; A es cero?
	jp z,si_		;216e   ; si: con acarreo
	cp 001h		;2171   ; 1?
	jp z,no		;2173   ; si: sin acarreo
	cp 002h		;2176   ; 2?
	jp z,no		;2178   ; si: sin acarreo
	jp si_		;217b   ; con acarreo
pasaria_atras:		; Acarreo si el MSX iba a pasar a su propio campo
	or a			;217e   ; A es cero?
	jr z,pasaria_atras_1		;217f   ; si: adelante, a 0x218B: 0 en el propio, 1 en el del contrario
	cp 001h		;2181   ; 1?
	jp z,no		;2183   ; si: sin acarreo
	cp 002h		;2186   ; 2?
	jp z,no		;2188   ; si: sin acarreo
pasaria_atras_1:
	call en_que_campo		;218b   ; 0 en el propio, 1 en el del contrario
	or a			;218e   ; el campo: es cero?
	jp z,no		;218f   ; si: sin acarreo
	push ix		;2192   ; guarda IX mientras llama a en_que_campo
	ld ix,(08f07h)		;2194   ; a quien se la pasa
	call en_que_campo		;2198   ; 0 en el propio, 1 en el del contrario
	pop ix		;219b   ; IX otra vez: pases que lleva el MSX
	or a			;219d   ; el campo: es cero?
	jp nz,no		;219e   ; no: sin acarreo
	ld hl,08eb1h		;21a1   ; pases que lleva el MSX
	dec (hl)			;21a4   ; pases que lleva el MSX - 1
	scf			;21a5   ; acarreo: pasaria_atras dice que no
	ret			;21a6   ; sale con acarreo de pasaria_atras
salta_al_rebote:		; Decide si salta a por un balon alto
	or a			;21a7   ; A es cero?
	jp z,salta_al_rebote_1		;21a8   ; si: adelante, a 0x21B3: acarreo si lo toca
	cp 001h		;21ab   ; 1?
	jr z,quiere_robar_2		;21ad   ; si: atras, a 0x2147: el mando del 1, en la imagen anterior
	cp 002h		;21af   ; 2?
	jr z,quiere_robar_3		;21b1   ; si: atras, a 0x215A: el mando del 2, en la imagen anterior
salta_al_rebote_1:
	call alcanza_el_balon		;21b3   ; acarreo si lo toca
	ret nc			;21b6   ; sale de salta_al_rebote si alcanza_el_balon vuelve con NC
	call azar		;21b7   ; un numero al azar en A
	ld de,(08c3eh)		;21ba   ; la dificultad
	cp e			;21be   ; numero al azar, contra la dificultad, byte bajo
	ret nc			;21bf   ; sale de salta_al_rebote si es mayor o igual (un numero al azar en A)
	call azar		;21c0   ; un numero al azar en A
	cp 0c8h		;21c3   ; numero al azar: 0xC8?
	ret			;21c5   ; sale con las banderas de esa comparacion de salta_al_rebote

; ----------------------------------------------------------------------
; DATOS suelto_ret_1: Un ret al que no llega nadie
;   0x21c6..0x21c7  (1 bytes)
DATA_suelto_ret_1:
	defb 0c9h	; 21c6

; ======================================================================
; CODIGO 0x21c7..0x21db  (20 bytes)
; ======================================================================


nadie_marcado:		; Todavia no se sabe a quien lleva cada jugador
	ld hl,00000h		;21c7
	ld (08ec4h),hl		;21ca   ; guarda el que lleva el jugador 1
	ld (08ec6h),hl		;21cd   ; guarda el que lleva el jugador 2
	ld a,(08ea7h)		;21d0   ; si hay un aviso
	or a			;21d3   ; si hay un aviso: es cero?
	ret z			;21d4   ; sale de nadie_marcado si es cero: si hay un aviso
	xor a			;21d5   ; A a cero, para si hay un aviso
	ld (08ea7h),a		;21d6   ; guarda si hay un aviso
	ret			;21d9   ; fin de nadie_marcado
nada_2:		; Un ret: no hace nada
	ret			;21da   ; aqui habia algo antes de pintar

; ----------------------------------------------------------------------
; DATOS suelto_ret_2: Un ret al que no llega nadie
;   0x21db..0x21dc  (1 bytes)
DATA_suelto_ret_2:
	defb 0c9h	; 21db

; ======================================================================
; CODIGO 0x21dc..0x374c  (5488 bytes)
; ======================================================================


t_canasta_1:		; Un ret: la canasta no hace nada de siempre
	ret			;21dc   ; las canastas solo tienen estados
red_1_quieta:		; Hasta que entra un tiro en la canasta de la izquierda
	ld (ix+003h),000h		;21dd   ; estado, a cero
	ld (ix+00ah),000h		;21e1   ; postura, a cero
	ld a,(08e85h)		;21e5   ; donde esta el balon
	cp 009h		;21e8   ; donde esta el balon: entra a la izquierda?
	ret nz			;21ea   ; sale de red_1_quieta si no es igual (donde esta el balon)
	ld a,(08e87h)		;21eb   ; cuenta de la canasta que entra
	cp 003h		;21ee   ; cuenta de la canasta que entra: 3?
	ret nc			;21f0   ; sale de red_1_quieta si es mayor o igual (cuenta de la canasta que entra)
red_1_se_mueve:		; La red, y su sonido
	ld (ix+003h),001h		;21f1   ; estado: 1
	ld iy,00c59h		;21f5   ; anda, a la derecha
	call anima		;21f9   ; la animacion IY
	ret nc			;21fc   ; sale de red_1_se_mueve si anima vuelve con NC
	ld a,001h		;21fd   ; en que canal: 1
	ld hl,09a31h		;21ff   ; la red, o el principio
	call pon_canal		;2202   ; la partitura HL en el canal A
	ld (ix+003h),000h		;2205   ; estado, a cero
	ret			;2209   ; fin de red_1_se_mueve
red_1_nada:		; Un ret: no hace nada
	ret			;220a   ; en este estado, la red no hace nada
t_canasta_2:		; Un ret: la canasta no hace nada de siempre
	ret			;220b   ; las canastas solo tienen estados
red_2_quieta:		; Hasta que entra un tiro en la canasta de la derecha
	ld (ix+003h),000h		;220c   ; estado, a cero
	ld (ix+00ah),000h		;2210   ; postura, a cero
	ld a,(08e85h)		;2214   ; donde esta el balon
	cp 00ah		;2217   ; donde esta el balon: entra a la derecha?
	ret nz			;2219   ; sale de red_2_quieta si no es igual (donde esta el balon)
	ld a,(08e87h)		;221a   ; cuenta de la canasta que entra
	cp 003h		;221d   ; cuenta de la canasta que entra: 3?
	ret nc			;221f   ; sale de red_2_quieta si es mayor o igual (cuenta de la canasta que entra)
red_2_se_mueve:		; La red, y su sonido
	ld (ix+003h),001h		;2220   ; estado: 1
	ld iy,00c59h		;2224   ; anda, a la derecha
	call anima		;2228   ; la animacion IY
	ret nc			;222b   ; sale de red_2_se_mueve si anima vuelve con NC
	ld a,001h		;222c   ; en que canal: 1
	ld hl,09a31h		;222e   ; la red, o el principio
	call pon_canal		;2231   ; la partitura HL en el canal A
	ld (ix+003h),000h		;2234   ; estado, a cero
	ret			;2238   ; fin de red_2_se_mueve
red_2_nada:		; Un ret: no hace nada
	ret			;2239   ; en este estado, la red no hace nada
ataca_o_vuelve:		; En su campo, a su sitio de salida; en el otro, de un sitio a otro
	call en_que_campo		;223a   ; 0 en el propio, 1 en el del contrario
	or a			;223d   ; el campo: es cero?
	jr nz,ronda_sus_sitios		;223e   ; no: de uno de sus ocho sitios a otro
	ld a,(ix+00bh)		;2240   ; tipo
	ld de,00d1bh		;2243   ; los sitios de salida
	call cuatro_bytes_de		;2246   ; DE y BC, la entrada A de la tabla DE
	call con_mando_si_ataca		;2249   ; el mando vale si lleva el balon
	call va_a		;224c   ; hacia la Y de DE y la X de BC
	ret			;224f   ; fin de ataca_o_vuelve
ronda_sus_sitios:		; De uno de sus ocho sitios a otro
	call esta_en_su_sitio		;2250   ; acarreo si esta en uno de sus ocho sitios
	jr c,ronda_sus_sitios_1		;2253   ; si: adelante, a 0x2258: el mando vale si lleva el balon
	call otro_sitio		;2255   ; uno de sus ocho sitios, al azar
ronda_sus_sitios_1:
	call con_mando_si_ataca		;2258   ; el mando vale si lleva el balon
	call anda		;225b   ; un paso, y la postura que toca
	ret nc			;225e   ; sale de ronda_sus_sitios si anda vuelve con NC
	call azar		;225f   ; un numero al azar en A
	cp 03ch		;2262   ; numero al azar: 0x3C?
	ret nc			;2264   ; sale de ronda_sus_sitios si es mayor o igual (un numero al azar en A)
	call otro_sitio		;2265   ; uno de sus ocho sitios, al azar
	ret			;2268   ; fin de ronda_sus_sitios
lo_lleva_mi_par:		; Z si el balon lo tiene el que le toca marcar
	ld a,(ix+00bh)		;2269   ; tipo
	ld de,00ccbh		;226c   ; a quien marca cada uno
	call cuatro_bytes_de		;226f   ; DE y BC, la entrada A de la tabla DE
	ld hl,(08eb3h)		;2272   ; quien lleva el balon
	or a			;2275   ; sin acarreo, para restar bien
	sbc hl,de		;2276   ; quien lleva el balon - los dos primeros
	ret			;2278   ; fin de lo_lleva_mi_par
soy_el_que_mas_cerca_esta:		; Z si, de los que defienden, es el mas cercano al balon
	ld iy,08d0ch		;2279   ; la ficha del primero del equipo 2
	ld a,(ix+00bh)		;227d   ; tipo
	cp 005h		;2280   ; tipo: 5?
	jr nc,soy_el_que_mas_cerca_esta_1		;2282   ; no: adelante, a 0x2288: Z si es el del equipo que esta mas cerca
	ld iy,08c62h		;2284   ; la ficha del primero del equipo 1
soy_el_que_mas_cerca_esta_1:
	jp soy_el_mas_cercano		;2288   ; Z si es el del equipo que esta mas cerca del balon
marca_a_su_par:		; Se pone entre el y el balon
	ld a,(ix+00bh)		;228b   ; tipo
	ld de,00ccbh		;228e   ; a quien marca cada uno
	call cuatro_bytes_de		;2291   ; DE y BC, la entrada A de la tabla DE
	push de			;2294   ; DE pasa a IY
	pop iy		;2295   ; y ya esta en IY
	push ix		;2297   ; guarda IX mientras llama a rumbo_y_distancia
	ld ix,08e82h		;2299   ; la ficha del balon
	ld b,000h		;229d
	ld c,008h		;229f
	call rumbo_y_distancia		;22a1   ; A que lado queda, y a cuanto
	pop ix		;22a4   ; IX otra vez: el rumbo
	ld a,(08edch)		;22a6   ; el rumbo
	cp 008h		;22a9   ; el rumbo: 8?
	jp z,espera_quieto		;22ab   ; si: parado, mirando a donde miraba
	ld hl,(08c3eh)		;22ae   ; la dificultad
	ld h,000h		;22b1
	ld de,000fah		;22b3   ; 250: para sumarlo
	add hl,de			;22b6   ; HL + 250: para sumarlo
	srl h		;22b7   ; entre 2: la dificultad
	rr l		;22b9   ; 250: para sumarlo, byte bajo: a la derecha, con el acarreo
	call azar		;22bb   ; un numero al azar en A
	cp l			;22be   ; numero al azar, contra L
	jr c,marca_a_su_par_1		;22bf   ; si: adelante, a 0x22C6: Y
	and 007h		;22c1   ; numero al azar: solo los bits de 7
	ld (08edch),a		;22c3   ; guarda el rumbo
marca_a_su_par_1:
	ld l,(iy+00ch)		;22c6   ; Y
	ld h,(iy+00dh)		;22c9   ; Y, byte alto
	ld (08ed0h),hl		;22cc   ; guarda Y del otro
	ld l,(iy+00eh)		;22cf   ; X
	ld h,(iy+00fh)		;22d2   ; X, byte alto
	ld (08eceh),hl		;22d5   ; guarda X del otro
	call azar		;22d8   ; un numero al azar en A
	and 003h		;22db   ; numero al azar: solo los bits de 3
	add a,002h		;22dd   ; numero al azar + 2
	ld e,a			;22df   ; numero al azar, a E
	call azar		;22e0   ; un numero al azar en A
	and 003h		;22e3   ; numero al azar: solo los bits de 3
	add a,002h		;22e5   ; numero al azar + 2
	ld d,a			;22e7   ; numero al azar, a D
	ld a,(08edch)		;22e8   ; el rumbo
	call sitio_a_unos_pasos		;22eb   ; DE y BC, el sitio a unos pasos en ese rumbo
	xor a			;22ee   ; A a cero, para si vale el mando
	ld (08ec1h),a		;22ef   ; guarda si vale el mando
	call va_a		;22f2   ; hacia la Y de DE y la X de BC
	ret			;22f5   ; fin de marca_a_su_par
se_pega_a_quien_lo_lleva:		; A 24 puntos por delante
	ld a,(ix+00bh)		;22f6   ; tipo
	ld de,00ccbh		;22f9   ; a quien marca cada uno
	call cuatro_bytes_de		;22fc   ; DE y BC, la entrada A de la tabla DE
	push de			;22ff   ; DE pasa a IY
	pop iy		;2300   ; y ya esta en IY
	ld bc,0ffe8h		;2302
	ld a,(iy+00bh)		;2305   ; tipo
	cp 005h		;2308   ; tipo: 5?
	jr nc,se_pega_a_quien_lo_lleva_1		;230a   ; no: adelante, a 0x230F: X
	ld bc,00018h		;230c   ; 24: para sumarlo
se_pega_a_quien_lo_lleva_1:
	ld l,(iy+00eh)		;230f   ; X
	ld h,(iy+00fh)		;2312   ; X, byte alto
	add hl,bc			;2315   ; HL + 24: para sumarlo
	push hl			;2316   ; HL pasa a BC
	pop bc			;2317   ; y ya esta en BC
	ld e,(iy+00ch)		;2318   ; Y
	ld d,(iy+00dh)		;231b   ; Y, byte alto
	call azar		;231e   ; un numero al azar en A
	cp 0c8h		;2321   ; numero al azar: 0xC8?
	jr nc,se_pega_a_quien_lo_lleva_2		;2323   ; no: adelante, a 0x232E: Y
	call azar		;2325   ; un numero al azar en A
	ld hl,(08c3eh)		;2328   ; la dificultad
	cp l			;232b   ; numero al azar, contra la dificultad, byte bajo
	jr c,se_pega_a_quien_lo_lleva_3		;232c   ; si: adelante, a 0x2334: si vale el mando
se_pega_a_quien_lo_lleva_2:
	ld e,(ix+00ch)		;232e   ; Y
	ld d,(ix+00dh)		;2331   ; Y, byte alto
se_pega_a_quien_lo_lleva_3:
	ld a,0ffh		;2334   ; 0xFF, para si vale el mando
	ld (08ec1h),a		;2336   ; guarda si vale el mando
	call va_a		;2339   ; hacia la Y de DE y la X de BC
	ret			;233c   ; fin de se_pega_a_quien_lo_lleva
t_jugador_1:		; De que se ocupa cada uno del equipo 1
	ld a,(08eadh)		;233d   ; en que esta el juego
	or a			;2340   ; en que esta el juego: es cero?
	jr nz,t_jugador_1_1		;2341   ; no: adelante, a 0x2348: que hace
	ld (ix+003h),000h		;2343   ; estado, a cero
	ret			;2347   ; fin de t_jugador_1
t_jugador_1_1:
	ld a,(ix+007h)		;2348   ; que hace
	or a			;234b   ; que hace: es cero?
	ret nz			;234c   ; sale de t_jugador_1 si no es cero: que hace
	ld a,(08e85h)		;234d   ; donde esta el balon
	cp 001h		;2350   ; donde esta el balon: lo lleva el 1?
	jr nz,t_jugador_1_2		;2352   ; no: adelante, a 0x2368: estado: 4
	ld (ix+003h),002h		;2354   ; estado: 2
	push ix		;2358   ; IX pasa a HL
	pop hl			;235a   ; y ya esta en HL
	ld de,(08eb3h)		;235b   ; quien lleva el balon
	or a			;235f   ; sin acarreo, para restar bien
	sbc hl,de		;2360   ; HL - quien lleva el balon
	ret z			;2362   ; sale de t_jugador_1 si es cero
	ld (ix+003h),003h		;2363   ; estado: 3
	ret			;2367   ; fin de t_jugador_1
t_jugador_1_2:
	cp 002h		;2368   ; donde esta el balon: lo lleva el 2?
	jr nz,t_jugador_1_3		;236a   ; no: adelante, a 0x2371: estado: 1
	ld (ix+003h),004h		;236c   ; estado: 4
	ret			;2370   ; fin de t_jugador_1
t_jugador_1_3:
	ld (ix+003h),001h		;2371   ; estado: 1
	ret			;2375   ; fin de t_jugador_1
salida_1:		; El equipo 1, a sus sitios del salto inicial
	ld (ix+003h),000h		;2376   ; estado, a cero
	ld a,(ix+00bh)		;237a   ; tipo
	ld de,00c6bh		;237d   ; los sitios del salto inicial
	call cuatro_bytes_de		;2380   ; DE y BC, la entrada A de la tabla DE
	ld (ix+01ah),e		;2383   ; guarda Y a la que va
	ld (ix+01bh),d		;2386   ; guarda Y a la que va, byte alto
	ld (ix+016h),c		;2389   ; guarda X a la que va
	ld (ix+017h),b		;238c   ; guarda X a la que va, byte alto
	xor a			;238f   ; A a cero, para si vale el mando
	ld (08ec1h),a		;2390   ; guarda si vale el mando
	call va_a		;2393   ; hacia la Y de DE y la X de BC
	ret nc			;2396   ; sale de salida_1 si va_a vuelve con NC
	call azar		;2397   ; un numero al azar en A
	and 007h		;239a   ; numero al azar: solo los bits de 7
	inc a			;239c   ; numero al azar + 1
	ld (08eb2h),a		;239d   ; guarda pases que quiere dar antes de tirar
	ret			;23a0   ; fin de salida_1
libre_1:		; El balon no es de nadie, o va por el aire
	ld (ix+003h),001h		;23a1   ; estado: 1
	ld a,(ix+007h)		;23a5   ; que hace
	or a			;23a8   ; que hace: es cero?
	jr z,libre_1_1		;23a9   ; si: adelante, a 0x23BF: donde esta el balon
	cp 001h		;23ab   ; que hace: 1?
	jp z,salta_en_el_centro_1		;23ad   ; si: sube a por el salto entre dos
	cp 002h		;23b0   ; que hace: 2?
	jp z,baja_del_salto_1		;23b2   ; si: Y espera
	cp 003h		;23b5   ; que hace: 3?
	jp z,libre_a_favor_1		;23b7   ; si: A su sitio, para tirar el tiro libre
	cp 004h		;23ba   ; que hace: 4?
	jp z,libre_en_contra_1		;23bc   ; si: A su sitio, para defender el tiro libre
libre_1_1:
	ld a,(08e85h)		;23bf   ; donde esta el balon
	cp 00bh		;23c2   ; donde esta el balon: salto entre dos?
	jr nz,libre_1_2		;23c4   ; no: adelante, a 0x23DE: en que esta el juego
	ld iy,08c62h		;23c6   ; la ficha del primero del equipo 1
	call soy_el_mas_cercano		;23ca   ; Z si es el del equipo que esta mas cerca del balon
	ret nz			;23cd   ; sale de libre_1 si soy_el_mas_cercano vuelve con NZ
	ld (ix+007h),001h		;23ce   ; que hace: 1
	ld (ix+013h),000h		;23d2   ; altura, a cero
	ld (ix+00ah),012h		;23d6   ; postura: 0x12
	call altura_del_salto		;23da   ; separa al jugador de su sombra
	ret			;23dd   ; fin de libre_1
libre_1_2:
	or a			;23de   ; donde esta el balon: es cero?
	jr nz,libre_1_5		;23df   ; no: adelante, a 0x240D
	ld a,(08eadh)		;23e1   ; en que esta el juego
	cp 001h		;23e4   ; en que esta el juego: se juega?
	jp z,balon_a_la_vista_1		;23e6   ; si: el mas cercano va a por el
	cp 002h		;23e9   ; en que esta el juego: saca de banda el 1?
	jp z,balon_a_la_vista_1		;23eb   ; si: el mas cercano va a por el
	cp 004h		;23ee   ; en que esta el juego: saca de fondo el 1?
	jp z,balon_a_la_vista_1		;23f0   ; si: el mas cercano va a por el
	cp 006h		;23f3   ; en que esta el juego: tiros libres del 1?
	jr nz,libre_1_3		;23f5   ; no: adelante, a 0x23FC: que hace: 4
	ld (ix+007h),003h		;23f7   ; que hace: 3
	ret			;23fb   ; fin de libre_1
libre_1_3:
	cp 007h		;23fc   ; en que esta el juego: tiros libres del 2?
	jr nz,libre_1_4		;23fe   ; no: adelante, a 0x2405: quieto, a la derecha
	ld (ix+007h),004h		;2400   ; que hace: 4
	ret			;2404   ; fin de libre_1
libre_1_4:
	ld iy,00c5fh		;2405   ; quieto, a la derecha
	call anima_segun_lado		;2409   ; tres bytes mas alla si mira a la izquierda
	ret			;240c   ; fin de libre_1
libre_1_5:
	cp 003h		;240d   ; donde esta el balon: pase del 1?
	jr nz,libre_1_6		;240f   ; no: adelante, a 0x2414
	jp pasan_los_mios_1		;2411   ; si es para el, lo coge
libre_1_6:
	cp 004h		;2414   ; donde esta el balon: pase del 2?
	jr nz,libre_1_7		;2416   ; no: adelante, a 0x241B: en que esta el juego
	jp pasan_los_otros_1		;2418   ; si esta cerca, intenta cortarlo
libre_1_7:
	cp 005h		;241b   ; donde esta el balon: tiro del 1?
	jr nz,libre_1_8		;241d   ; no: adelante, a 0x2428: en que esta el juego
	ld a,(08eadh)		;241f   ; en que esta el juego
	cp 006h		;2422   ; en que esta el juego: tiros libres del 1?
	jp nz,balon_a_la_vista_1		;2424   ; no: el mas cercano va a por el
	ret			;2427   ; fin de libre_1
libre_1_8:
	cp 006h		;2428   ; donde esta el balon: tiro del 2?
	jr nz,libre_1_9		;242a   ; no: adelante, a 0x2435
	ld a,(08eadh)		;242c   ; en que esta el juego
	cp 007h		;242f   ; en que esta el juego: tiros libres del 2?
	jp nz,balon_a_la_vista_1		;2431   ; no: el mas cercano va a por el
	ret			;2434   ; fin de libre_1
libre_1_9:
	cp 007h		;2435   ; donde esta el balon: rebote a la derecha?
	jr nz,libre_1_10		;2437   ; no: adelante, a 0x243C
	jp balon_a_la_vista_1		;2439   ; el mas cercano va a por el
libre_1_10:
	cp 008h		;243c   ; donde esta el balon: rebote a la izquierda?
	jr nz,libre_1_11		;243e   ; no: adelante, a 0x2443: quieto, a la derecha
	jp balon_a_la_vista_1		;2440   ; el mas cercano va a por el
libre_1_11:
	cp 009h		;2443   ; donde esta el balon: entra a la izquierda?
	jr nz,libre_1_12		;2445   ; no: adelante, a 0x244F: quieto, a la derecha
	ld iy,00c5fh		;2447   ; quieto, a la derecha
	call anima_segun_lado		;244b   ; tres bytes mas alla si mira a la izquierda
	ret			;244e   ; fin de libre_1
libre_1_12:
	cp 00ah		;244f   ; donde esta el balon: entra a la derecha?
	jr nz,libre_1_13		;2451   ; no: adelante, a 0x245B: altura
	ld iy,00c5fh		;2453   ; quieto, a la derecha
	call anima_segun_lado		;2457   ; tres bytes mas alla si mira a la izquierda
	ret			;245a   ; fin de libre_1
libre_1_13:
	ret			;245b   ; fin de libre_1
salta_en_el_centro_1:		; Sube a por el salto entre dos
	ld a,(ix+013h)		;245c   ; altura
	add a,002h		;245f   ; altura + 2
	ld (ix+013h),a		;2461   ; guarda altura
	call altura_del_salto		;2464   ; separa al jugador de su sombra
	ld a,(ix+013h)		;2467   ; altura
	cp 004h		;246a   ; altura: 4?
	ret c			;246c   ; sale de salta_en_el_centro_1 si es menor (altura)
	ld a,(08c3bh)		;246d   ; quien lleva el equipo 1
	call toca_en_el_salto		;2470   ; quien da al balon en el salto entre dos
	jr nc,salta_en_el_centro_1_2		;2473   ; no: adelante, a 0x2491: altura
	ld a,(ix+013h)		;2475   ; altura
	cp 006h		;2478   ; altura: 6?
	jr c,salta_en_el_centro_1_1		;247a   ; si: adelante, a 0x2486: que hace: 2
	ld a,008h		;247c   ; 8, para donde esta el balon
	ld (08e85h),a		;247e   ; guarda donde esta el balon
	ld hl,08e83h		;2481   ; las marcas del balon
	res 3,(hl)		;2484   ; quita: ya ha empezado
salta_en_el_centro_1_1:
	ld (ix+007h),002h		;2486   ; que hace: 2
	ld (ix+00ah),017h		;248a   ; postura: 0x17
	jp altura_del_salto		;248e   ; separa al jugador de su sombra
salta_en_el_centro_1_2:
	ld a,(ix+013h)		;2491   ; altura
	cp 008h		;2494   ; altura: 8?
	ret c			;2496   ; sale de salta_en_el_centro_1 si es menor (altura)
	ld (ix+007h),002h		;2497   ; que hace: 2
	ret			;249b   ; fin de salta_en_el_centro_1
baja_del_salto_1:		; Y espera
	ld a,(ix+013h)		;249c   ; altura
	or a			;249f   ; altura: es cero?
	jr z,baja_del_salto_1_1		;24a0   ; si: adelante, a 0x24AB: parado, mirando a donde miraba
	sub 002h		;24a2   ; altura - 2
	ld (ix+013h),a		;24a4   ; guarda altura
	call altura_del_salto		;24a7   ; separa al jugador de su sombra
	ret			;24aa   ; fin de baja_del_salto_1
baja_del_salto_1_1:
	call espera_quieto		;24ab   ; parado, mirando a donde miraba
	ld a,(08e85h)		;24ae   ; donde esta el balon
	cp 00bh		;24b1   ; donde esta el balon: salto entre dos?
	ret z			;24b3   ; sale de baja_del_salto_1 si es igual (donde esta el balon)
	ld (ix+007h),000h		;24b4   ; que hace, a cero
	ret			;24b8   ; fin de baja_del_salto_1
pasan_los_mios_1:		; Si es para el, lo coge
	push ix		;24b9   ; IX pasa a HL
	pop hl			;24bb   ; y ya esta en HL
	ld de,(08eb5h)		;24bc   ; a quien va el pase
	or a			;24c0   ; sin acarreo, para restar bien
	sbc hl,de		;24c1   ; HL - a quien va el pase
	jr z,pasan_los_mios_1_1		;24c3   ; si: adelante, a 0x24CE: acarreo si lo toca
	call alcanza_el_balon		;24c5   ; acarreo si lo toca
	jr c,pasan_los_mios_1_2		;24c8   ; si: adelante, a 0x24E7: se vuelve hacia el lado del balon
	call ataca_o_vuelve		;24ca   ; en su campo, a su sitio de salida
	ret			;24cd   ; fin de pasan_los_mios_1
pasan_los_mios_1_1:
	call alcanza_el_balon		;24ce   ; acarreo si lo toca
	jr c,pasan_los_mios_1_2		;24d1   ; si: adelante, a 0x24E7: se vuelve hacia el lado del balon
	ld a,(08c3bh)		;24d3   ; quien lleva el equipo 1
	call que_defienda_solo		;24d6   ; acarreo si lo lleva el MSX
	jp nc,va_a_por_el_balon		;24d9   ; no: con el mando, si se esta jugando
	call bajo_el_aro		;24dc   ; acarreo si esta a menos de 24 puntos de la canasta
	ret c			;24df   ; sale de pasan_los_mios_1 si bajo_el_aro vuelve con C
	call cerca_por_el_fondo		;24e0   ; acarreo si esta casi debajo y en la misma linea
	ret c			;24e3   ; sale de pasan_los_mios_1 si cerca_por_el_fondo vuelve con C
	jp va_a_por_el_balon		;24e4   ; con el mando, si se esta jugando
pasan_los_mios_1_2:
	call mira_al_balon		;24e7   ; se vuelve hacia el lado del balon
	ld (ix+00ah),01eh		;24ea   ; postura: 0x1E
	bit 2,(ix+001h)		;24ee   ; mira a la izquierda?
	jr z,pasan_los_mios_1_3		;24f2   ; no: adelante, a 0x24F8: donde esta el balon
	ld (ix+00ah),01fh		;24f4   ; postura: 0x1F
pasan_los_mios_1_3:
	ld a,001h		;24f8   ; 1, para donde esta el balon
	ld (08e85h),a		;24fa   ; guarda donde esta el balon
	push ix		;24fd   ; IX pasa a HL
	pop hl			;24ff   ; y ya esta en HL
	ld (08eb3h),hl		;2500   ; guarda quien lleva el balon
	ld hl,00000h		;2503
	ld (08eb5h),hl		;2506   ; guarda a quien va el pase
	ret			;2509   ; fin de pasan_los_mios_1
pasan_los_otros_1:		; Si esta cerca, intenta cortarlo
	ld iy,08c62h		;250a   ; la ficha del primero del equipo 1
	call soy_el_mas_cercano		;250e   ; Z si es el del equipo que esta mas cerca del balon
	jr z,pasan_los_otros_1_1		;2511   ; si: adelante, a 0x2516: con el mando, si se esta jugando
	jp marca_a_su_par		;2513   ; se pone entre el y el balon
pasan_los_otros_1_1:
	call va_a_por_el_balon		;2516   ; con el mando, si se esta jugando
	ld a,(08c3bh)		;2519   ; quien lleva el equipo 1
	call corta_el_pase		;251c   ; decide si salta a por un pase del otro equipo
	ret nc			;251f   ; sale de pasan_los_otros_1 si corta_el_pase vuelve con NC
	call mira_al_balon		;2520   ; se vuelve hacia el lado del balon
	ld (ix+013h),000h		;2523   ; altura, a cero
	ld (ix+00ah),012h		;2527   ; postura: 0x12
	bit 2,(ix+001h)		;252b   ; mira a la izquierda?
	jr z,pasan_los_otros_1_2		;252f   ; no: adelante, a 0x2535: separa al jugador de su sombra
	ld (ix+00ah),013h		;2531   ; postura: 0x13
pasan_los_otros_1_2:
	call altura_del_salto		;2535   ; separa al jugador de su sombra
	call alcanza_el_balon		;2538   ; acarreo si lo toca
	ret nc			;253b   ; sale de pasan_los_otros_1 si alcanza_el_balon vuelve con NC
	ld a,001h		;253c   ; 1, para donde esta el balon
	ld (08e85h),a		;253e   ; guarda donde esta el balon
	push ix		;2541   ; IX pasa a HL
	pop hl			;2543   ; y ya esta en HL
	ld (08eb3h),hl		;2544   ; guarda quien lleva el balon
	ld hl,00000h		;2547
	ld (08eb5h),hl		;254a   ; guarda a quien va el pase
	ret			;254d   ; fin de pasan_los_otros_1
balon_a_la_vista_1:		; El mas cercano va a por el
	ld iy,08c62h		;254e   ; la ficha del primero del equipo 1
	call soy_el_mas_cercano		;2552   ; Z si es el del equipo que esta mas cerca del balon
	jp nz,espera_quieto		;2555   ; no: parado, mirando a donde miraba
	ld a,(08e95h)		;2558   ; altura del balon
	cp 011h		;255b   ; altura del balon: 0x11?
	jr nc,balon_a_la_vista_1_3		;255d   ; no: adelante, a 0x25A1: donde esta el balon
	call alcanza_el_balon		;255f   ; acarreo si lo toca
	jr nc,balon_a_la_vista_1_2		;2562   ; no: adelante, a 0x259D: con el mando, si se esta jugando
	ld hl,(08e8eh)		;2564   ; Y del balon
	ld (ix+00ch),l		;2567   ; guarda Y
	ld (ix+00dh),h		;256a   ; guarda Y, byte alto
	ld hl,(08e90h)		;256d   ; X del balon
	ld de,0fff8h		;2570   ; 8 menos, al sumarlo
	add hl,de			;2573   ; X del balon + 8 menos, al sumarlo
	ld (ix+00eh),l		;2574   ; guarda X
	ld (ix+00fh),h		;2577   ; guarda X, byte alto
	call mira_al_balon		;257a   ; se vuelve hacia el lado del balon
	ld (ix+00ah),01eh		;257d   ; postura: 0x1E
	bit 2,(ix+001h)		;2581   ; mira a la izquierda?
	jr z,balon_a_la_vista_1_1		;2585   ; no: adelante, a 0x258B: donde esta el balon
	ld (ix+00ah),01fh		;2587   ; postura: 0x1F
balon_a_la_vista_1_1:
	ld a,001h		;258b   ; 1, para donde esta el balon
	ld (08e85h),a		;258d   ; guarda donde esta el balon
	push ix		;2590   ; IX pasa a HL
	pop hl			;2592   ; y ya esta en HL
	ld (08eb3h),hl		;2593   ; guarda quien lleva el balon
	ld hl,00000h		;2596
	ld (08eb5h),hl		;2599   ; guarda a quien va el pase
	ret			;259c   ; fin de balon_a_la_vista_1
balon_a_la_vista_1_2:
	call va_a_por_el_balon		;259d   ; con el mando, si se esta jugando
	ret			;25a0   ; fin de balon_a_la_vista_1
balon_a_la_vista_1_3:
	ld a,(08e85h)		;25a1   ; donde esta el balon
	cp 005h		;25a4   ; donde esta el balon: tiro del 1?
	jp z,va_a_por_el_balon		;25a6   ; si: con el mando, si se esta jugando
	ld a,(08c3bh)		;25a9   ; quien lleva el equipo 1
	call salta_al_rebote		;25ac   ; decide si salta a por un balon alto
	jp nc,va_a_por_el_balon		;25af   ; no: con el mando, si se esta jugando
	call salta_a_por_el		;25b2   ; un salto con los brazos arriba
	ld a,(08e95h)		;25b5   ; altura del balon
	cp 038h		;25b8   ; altura del balon: 0x38?
	ret nc			;25ba   ; sale de balon_a_la_vista_1 si es mayor o igual (altura del balon)
	call alcanza_el_balon		;25bb   ; acarreo si lo toca
	ret nc			;25be   ; sale de balon_a_la_vista_1 si alcanza_el_balon vuelve con NC
	ld a,001h		;25bf   ; 1, para donde esta el balon
	ld (08e85h),a		;25c1   ; guarda donde esta el balon
	push ix		;25c4   ; IX pasa a HL
	pop hl			;25c6   ; y ya esta en HL
	ld (08eb3h),hl		;25c7   ; guarda quien lleva el balon
	ld hl,00000h		;25ca
	ld (08eb5h),hl		;25cd   ; guarda a quien va el pase
	ret			;25d0   ; fin de balon_a_la_vista_1
libre_a_favor_1:		; A su sitio, para tirar el tiro libre
	ld a,(ix+00bh)		;25d1   ; tipo
	ld de,00e13h		;25d4   ; sitios del tiro libre del 1, quien ataca
	call cuatro_bytes_de		;25d7   ; DE y BC, la entrada A de la tabla DE
	xor a			;25da   ; A a cero, para si vale el mando
	ld (08ec1h),a		;25db   ; guarda si vale el mando
	call va_a		;25de   ; hacia la Y de DE y la X de BC
	call en_su_sitio_del_libre_1		;25e1   ; acarreo si estan todos, para el tiro libre del equipo 1
	ret nc			;25e4   ; sale de libre_a_favor_1 si en_su_sitio_del_libre_1 vuelve con NC
	ld (ix+007h),000h		;25e5   ; que hace, a cero
	ld a,(ix+00bh)		;25e9   ; tipo
	cp 000h		;25ec   ; tipo: 0?
	ret nz			;25ee   ; sale de libre_a_favor_1 si no es igual (tipo)
	ld a,001h		;25ef   ; 1, para donde esta el balon
	ld (08e85h),a		;25f1   ; guarda donde esta el balon
	push ix		;25f4   ; IX pasa a HL
	pop hl			;25f6   ; y ya esta en HL
	ld (08eb3h),hl		;25f7   ; guarda quien lleva el balon
	ld hl,00000h		;25fa
	ld (08eb5h),hl		;25fd   ; guarda a quien va el pase
	ret			;2600   ; fin de libre_a_favor_1
libre_en_contra_1:		; A su sitio, para defender el tiro libre
	ld a,(ix+00bh)		;2601   ; tipo
	ld de,00e3bh		;2604   ; sitios del tiro libre del 2, quien defiende
	call cuatro_bytes_de		;2607   ; DE y BC, la entrada A de la tabla DE
	xor a			;260a   ; A a cero, para si vale el mando
	ld (08ec1h),a		;260b   ; guarda si vale el mando
	call va_a		;260e   ; hacia la Y de DE y la X de BC
	jr c,libre_en_contra_1_1		;2611   ; si: adelante, a 0x2614: que hace, a cero
	ret			;2613   ; fin de libre_en_contra_1
libre_en_contra_1_1:
	ld (ix+007h),000h		;2614   ; que hace, a cero
	ret			;2618   ; fin de libre_en_contra_1
con_balon_1:		; El del equipo 1 que lo lleva
	ld a,(ix+007h)		;2619   ; que hace
	or a			;261c   ; que hace: es cero?
	jr z,con_balon_1_1		;261d   ; si: adelante, a 0x2647: en que esta el juego
	cp 001h		;261f   ; que hace: 1?
	jp z,sube_a_tirar_1		;2621   ; si: cuatro puntos mas alto cada imagen
	cp 002h		;2624   ; que hace: 2?
	jp z,baja_sin_tirar_1		;2626   ; si: si cae con el balon, DOBLES
	cp 003h		;2629   ; que hace: 3?
	jp z,acaba_de_pasar_1		;262b   ; si: los brazos por delante, cuatro imagenes
	cp 004h		;262e   ; que hace: 4?
	jp z,acaba_de_sacar_1		;2630   ; si: Y empieza el juego
	cp 005h		;2633   ; que hace: 5?
	jp z,va_al_aro_1		;2635   ; si: mate o bandeja
	cp 006h		;2638   ; que hace: 6?
	jp z,baja_del_aro_1		;263a   ; si: hasta el suelo
	cp 007h		;263d   ; que hace: 7?
	jp z,tira_el_libre_1		;263f   ; si: tres imagenes
	cp 008h		;2642   ; que hace: 8?
	jp z,tira_de_lejos_1		;2644   ; si: desde su propio campo
con_balon_1_1:
	ld a,(08eadh)		;2647   ; en que esta el juego
	cp 001h		;264a   ; en que esta el juego: se juega?
	jr z,juega_el_balon_1		;264c   ; si: tira, pasa o anda
	cp 002h		;264e   ; en que esta el juego: saca de banda el 1?
	jp z,saca_1		;2650   ; si: elige a quien, y saca
	cp 004h		;2653   ; en que esta el juego: saca de fondo el 1?
	jp z,saca_1		;2655   ; si: elige a quien, y saca
	cp 006h		;2658   ; en que esta el juego: tiros libres del 1?
	jp z,bota_antes_del_libre_1		;265a   ; si: hasta que se decide a tirar
juega_el_balon_1:		; Tira, pasa o anda
	ld a,(08c3bh)		;265d   ; quien lleva el equipo 1
	call quiere_tirar		;2660   ; decide si salta para tirar
	jr nc,juega_el_balon_1_5		;2663   ; no: adelante, a 0x26DB: quien lleva el equipo 1
	call bajo_el_aro		;2665   ; acarreo si esta a menos de 24 puntos de la canasta
	jr nc,juega_el_balon_1_1		;2668   ; no: adelante, a 0x2681: acarreo si esta casi debajo y en la misma
	ld (ix+007h),005h		;266a   ; que hace: 5
	ld a,018h		;266e   ; 0x18, para altura del balon
	ld (08e95h),a		;2670   ; guarda altura del balon
	ld (ix+013h),000h		;2673   ; altura, a cero
	ld (ix+00ah),018h		;2677   ; postura: 0x18
	call altura_del_salto		;267b   ; separa al jugador de su sombra
	jp con_balon_1		;267e   ; el del equipo 1 que lo lleva
juega_el_balon_1_1:
	call cerca_por_el_fondo		;2681   ; acarreo si esta casi debajo y en la misma linea
	jr nc,juega_el_balon_1_2		;2684   ; no: adelante, a 0x269D: 0 en el propio, 1 en el del contrario
	ld (ix+007h),005h		;2686   ; que hace: 5
	ld a,018h		;268a   ; 0x18, para altura del balon
	ld (08e95h),a		;268c   ; guarda altura del balon
	ld (ix+013h),000h		;268f   ; altura, a cero
	ld (ix+00ah),022h		;2693   ; postura: 0x22
	call altura_del_salto		;2697   ; separa al jugador de su sombra
	jp con_balon_1		;269a   ; el del equipo 1 que lo lleva
juega_el_balon_1_2:
	call en_que_campo		;269d   ; 0 en el propio, 1 en el del contrario
	or a			;26a0   ; el campo: es cero?
	jr nz,juega_el_balon_1_3		;26a1   ; no: adelante, a 0x26B0: que hace: 1
	ld (ix+007h),008h		;26a3   ; que hace: 8
	ld (ix+013h),000h		;26a7   ; altura, a cero
	ld (ix+00ah),02ch		;26ab   ; postura: 0x2C
	ret			;26af   ; fin de juega_el_balon_1
juega_el_balon_1_3:
	ld (ix+007h),001h		;26b0   ; que hace: 1
	ld a,018h		;26b4   ; 0x18, para altura del balon
	ld (08e95h),a		;26b6   ; guarda altura del balon
	ld (ix+013h),000h		;26b9   ; altura, a cero
	ld (ix+008h),000h		;26bd   ; velocidad en X, a cero
	ld (ix+009h),000h		;26c1   ; velocidad en Y, a cero
	call postura_de_tiro_1		;26c5   ; segun desde donde tira el equipo 1
	ld (ix+00ah),a		;26c8   ; guarda postura
	bit 2,(ix+001h)		;26cb   ; mira a la izquierda?
	jr z,juega_el_balon_1_4		;26cf   ; no: adelante, a 0x26D5: separa al jugador de su sombra
	ld (ix+00ah),014h		;26d1   ; postura: 0x14
juega_el_balon_1_4:
	call altura_del_salto		;26d5   ; separa al jugador de su sombra
	jp con_balon_1		;26d8   ; el del equipo 1 que lo lleva
juega_el_balon_1_5:
	ld a,(08c3bh)		;26db   ; quien lleva el equipo 1
	call quiere_pasar		;26de   ; decide si pasa el balon
	jr nc,juega_el_balon_1_9		;26e1   ; no: adelante, a 0x275A: el campo en que esta
	call bajo_el_aro		;26e3   ; acarreo si esta a menos de 24 puntos de la canasta
	jr nc,juega_el_balon_1_6		;26e6   ; no: adelante, a 0x26FF: acarreo si esta casi debajo y en la misma
	ld (ix+007h),005h		;26e8   ; que hace: 5
	ld a,018h		;26ec   ; 0x18, para altura del balon
	ld (08e95h),a		;26ee   ; guarda altura del balon
	ld (ix+013h),000h		;26f1   ; altura, a cero
	ld (ix+00ah),018h		;26f5   ; postura: 0x18
	call altura_del_salto		;26f9   ; separa al jugador de su sombra
	jp con_balon_1		;26fc   ; el del equipo 1 que lo lleva
juega_el_balon_1_6:
	call cerca_por_el_fondo		;26ff   ; acarreo si esta casi debajo y en la misma linea
	jr nc,juega_el_balon_1_7		;2702   ; no: adelante, a 0x271B: quien lleva el equipo 1
	ld (ix+007h),005h		;2704   ; que hace: 5
	ld a,018h		;2708   ; 0x18, para altura del balon
	ld (08e95h),a		;270a   ; guarda altura del balon
	ld (ix+013h),000h		;270d   ; altura, a cero
	ld (ix+00ah),022h		;2711   ; postura: 0x22
	call altura_del_salto		;2715   ; separa al jugador de su sombra
	jp con_balon_1		;2718   ; el del equipo 1 que lo lleva
juega_el_balon_1_7:
	ld a,(08c3bh)		;271b   ; quien lleva el equipo 1
	call a_quien_pasa		;271e   ; elige a quien, el MSX o el mando
	ld a,(08c3bh)		;2721   ; quien lleva el equipo 1
	call pasaria_atras		;2724   ; acarreo si el MSX iba a pasar a su propio campo
	jr c,juega_el_balon_1_9		;2727   ; si: adelante, a 0x275A: el campo en que esta
	ld hl,00000h		;2729
	ld de,(08f07h)		;272c   ; a quien se la pasa
	ld (08eb5h),de		;2730   ; guarda a quien va el pase
	ld a,(08f06h)		;2734   ; 0xFF si no pasa a nadie
	cp 0ffh		;2737   ; es 0xFF? (0xFF si no pasa a nadie)
	jr nz,juega_el_balon_1_8		;2739   ; no: adelante, a 0x273E: quien lleva el balon
	ld (08eb5h),hl		;273b   ; guarda a quien va el pase
juega_el_balon_1_8:
	ld (08eb3h),hl		;273e   ; guarda quien lleva el balon
	ld a,003h		;2741   ; 3, para donde esta el balon
	ld (08e85h),a		;2743   ; guarda donde esta el balon
	ld hl,08e83h		;2746   ; las marcas del balon
	res 3,(hl)		;2749   ; quita: ya ha empezado
	ld (ix+007h),003h		;274b   ; que hace: 3
	ld (ix+005h),000h		;274f   ; cuenta, a cero
	ld a,(08c3bh)		;2753   ; quien lleva el equipo 1
	call mira_al_companero		;2756   ; el que pasa se vuelve hacia quien recibe
	ret			;2759   ; fin de juega_el_balon_1
juega_el_balon_1_9:
	call apunta_el_campo		;275a   ; el campo en que esta
	call ataca_o_vuelve		;275d   ; en su campo, a su sitio de salida
	call ha_vuelto_atras		;2760   ; acarreo si ha pasado del campo contrario al suyo
	ret nc			;2763   ; sale de juega_el_balon_1 si ha_vuelto_atras vuelve con NC
	ld hl,01287h		;2764   ; CAMPO ATRAS
	call pon_aviso		;2767   ; un cartel
	xor a			;276a   ; A a cero, para donde esta el balon
	ld (08e85h),a		;276b   ; guarda donde esta el balon
	ld (08e95h),a		;276e   ; guarda altura del balon
	call al_borde_de_la_banda		;2771   ; el balon, a la linea de banda
	ld a,003h		;2774   ; 3, para en que esta el juego
	ld (08eadh),a		;2776   ; guarda en que esta el juego
	ld hl,00000h		;2779
	ld (08eb3h),hl		;277c   ; guarda quien lleva el balon
	ld hl,00000h		;277f
	ld (08eb5h),hl		;2782   ; guarda a quien va el pase
	ret			;2785   ; fin de juega_el_balon_1
sube_a_tirar_1:		; Cuatro puntos mas alto cada imagen
	ld a,(ix+013h)		;2786   ; altura
	add a,004h		;2789   ; altura + 4
	ld (ix+013h),a		;278b   ; guarda altura
	call altura_del_salto		;278e   ; separa al jugador de su sombra
	ld a,(ix+013h)		;2791   ; altura
	cp 008h		;2794   ; altura: 8?
	ret c			;2796   ; sale de sube_a_tirar_1 si es menor (altura)
	ld a,(08c3bh)		;2797   ; quien lleva el equipo 1
	call suelta_el_tiro		;279a   ; decide si suelta ya el balon
	jr c,sube_a_tirar_1_1		;279d   ; si: adelante, a 0x27AA: quien lleva el balon
	ld a,(ix+013h)		;279f   ; altura
	cp 010h		;27a2   ; altura: 0x10?
	ret c			;27a4   ; sale de sube_a_tirar_1 si es menor (altura)
	ld (ix+007h),002h		;27a5   ; que hace: 2
	ret			;27a9   ; fin de sube_a_tirar_1
sube_a_tirar_1_1:
	ld hl,00000h		;27aa
	ld (08eb3h),hl		;27ad   ; guarda quien lleva el balon
	ld hl,00000h		;27b0
	ld (08eb5h),hl		;27b3   ; guarda a quien va el pase
	ld a,005h		;27b6   ; donde esta el balon: tiro del 1
	ld (08e85h),a		;27b8   ; guarda donde esta el balon
	ld hl,08e83h		;27bb   ; las marcas del balon
	res 3,(hl)		;27be   ; quita: ya ha empezado
	ld a,(ix+013h)		;27c0   ; altura
	and 0f8h		;27c3   ; altura: solo los bits de 0xF8
	add a,010h		;27c5   ; altura + 0x10
	ld (08e95h),a		;27c7   ; guarda altura del balon
	ld a,(08c3bh)		;27ca   ; quien lleva el equipo 1
	call va_a_entrar		;27cd   ; los puntos que vale el tiro, y si entra
	ld (ix+007h),002h		;27d0   ; que hace: 2
	ld a,(ix+00ah)		;27d4   ; postura
	add a,002h		;27d7   ; postura + 2
	ld (ix+00ah),a		;27d9   ; guarda postura
	bit 2,(ix+001h)		;27dc   ; mira a la izquierda?
	jp z,altura_del_salto		;27e0   ; no: separa al jugador de su sombra
	ld (ix+00ah),016h		;27e3   ; postura: 0x16
	jp altura_del_salto		;27e7   ; separa al jugador de su sombra
baja_sin_tirar_1:		; Si cae con el balon, DOBLES
	ld a,(ix+013h)		;27ea   ; altura
	sub 004h		;27ed   ; altura - 4
	ld (ix+013h),a		;27ef   ; guarda altura
	call altura_del_salto		;27f2   ; separa al jugador de su sombra
	ld a,(ix+013h)		;27f5   ; altura
	or a			;27f8   ; altura: es cero?
	ret nz			;27f9   ; sale de baja_sin_tirar_1 si no es cero: altura
	ld (ix+007h),000h		;27fa   ; que hace, a cero
	ld a,(ix+00ah)		;27fe   ; postura
	cp 010h		;2801   ; postura: 0x10?
	jr z,baja_sin_tirar_1_1		;2803   ; si: adelante, a 0x2810: DOBLES
	cp 0a0h		;2805   ; postura: 0xA0?
	jr z,baja_sin_tirar_1_1		;2807   ; si: adelante, a 0x2810: DOBLES
	cp 0d0h		;2809   ; postura: 0xD0?
	jr z,baja_sin_tirar_1_1		;280b   ; si: adelante, a 0x2810: DOBLES
	cp 014h		;280d   ; postura: 0x14?
	ret nz			;280f   ; sale de baja_sin_tirar_1 si no es igual
baja_sin_tirar_1_1:
	ld hl,0128fh		;2810   ; DOBLES
	call pon_aviso		;2813   ; un cartel
	xor a			;2816   ; A a cero, para donde esta el balon
	ld (08e85h),a		;2817   ; guarda donde esta el balon
	ld (08e95h),a		;281a   ; guarda altura del balon
	call al_borde_de_la_banda		;281d   ; el balon, a la linea de banda
	ld a,003h		;2820   ; 3, para en que esta el juego
	ld (08eadh),a		;2822   ; guarda en que esta el juego
	ld hl,00000h		;2825
	ld (08eb3h),hl		;2828   ; guarda quien lleva el balon
	ld hl,00000h		;282b
	ld (08eb5h),hl		;282e   ; guarda a quien va el pase
	ret			;2831   ; fin de baja_sin_tirar_1
acaba_de_pasar_1:		; Los brazos por delante, cuatro imagenes
	ld (ix+00ah),020h		;2832   ; postura: 0x20
	bit 2,(ix+001h)		;2836   ; mira a la izquierda?
	jr z,acaba_de_pasar_1_1		;283a   ; no: adelante, a 0x2840: cuenta, uno mas
	ld (ix+00ah),021h		;283c   ; postura: 0x21
acaba_de_pasar_1_1:
	inc (ix+005h)		;2840   ; cuenta, uno mas
	ld a,(ix+005h)		;2843   ; cuenta
	cp 004h		;2846   ; cuenta: 4?
	ret c			;2848   ; sale de acaba_de_pasar_1 si es menor (cuenta)
	ld (ix+007h),000h		;2849   ; que hace, a cero
	ret			;284d   ; fin de acaba_de_pasar_1
acaba_de_sacar_1:		; Y empieza el juego
	ld (ix+00ah),020h		;284e   ; postura: 0x20
	bit 2,(ix+001h)		;2852   ; mira a la izquierda?
	jr z,acaba_de_sacar_1_1		;2856   ; no: adelante, a 0x285C: cuenta, uno mas
	ld (ix+00ah),021h		;2858   ; postura: 0x21
acaba_de_sacar_1_1:
	inc (ix+005h)		;285c   ; cuenta, uno mas
	ld a,(ix+005h)		;285f   ; cuenta
	cp 001h		;2862   ; cuenta: 1?
	ret c			;2864   ; sale de acaba_de_sacar_1 si es menor (cuenta)
	ld (ix+007h),000h		;2865   ; que hace, a cero
	ld a,001h		;2869   ; 1, para en que esta el juego
	ld (08eadh),a		;286b   ; guarda en que esta el juego
	ret			;286e   ; fin de acaba_de_sacar_1
va_al_aro_1:		; Mate o bandeja: hasta la canasta
	ld a,(ix+013h)		;286f   ; altura
	add a,008h		;2872   ; altura + 8
	ld (ix+013h),a		;2874   ; guarda altura
	ld a,(ix+013h)		;2877   ; altura
	cp 018h		;287a   ; altura: 0x18?
	jr c,va_al_aro_1_1		;287c   ; si: adelante, a 0x2882: separa al jugador de su sombra
	ld (ix+013h),018h		;287e   ; altura: 0x18
va_al_aro_1_1:
	call altura_del_salto		;2882   ; separa al jugador de su sombra
	ld de,(08de4h)		;2885   ; la Y de la canasta de la derecha
	ld hl,(08de6h)		;2889   ; la X de la canasta de la derecha
	ld bc,0fff0h		;288c   ; 16 menos, al sumarlo
	add hl,bc			;288f   ; la X de la canasta de la derecha + 16 menos, al sumarlo
	ld (ix+01ah),e		;2890   ; guarda Y a la que va
	ld (ix+01bh),d		;2893   ; guarda Y a la que va, byte alto
	ld (ix+016h),l		;2896   ; guarda X a la que va
	ld (ix+017h),h		;2899   ; guarda X a la que va, byte alto
	xor a			;289c   ; A a cero, para si vale el mando
	ld (08ec1h),a		;289d   ; guarda si vale el mando
	call decide_y_anda		;28a0   ; el mando, si lo lleva una persona
	ret nc			;28a3   ; sale de va_al_aro_1 si decide_y_anda vuelve con NC
	ld a,(ix+013h)		;28a4   ; altura
	cp 018h		;28a7   ; altura: 0x18?
	ret c			;28a9   ; sale de va_al_aro_1 si es menor (altura)
	ld a,(ix+00ah)		;28aa   ; postura
	cp 022h		;28ad   ; postura: 0x22?
	jr nz,va_al_aro_1_2		;28af   ; no: adelante, a 0x28B8: postura:
	ld (ix+00ah),012h		;28b1   ; postura: 0x12
	jp va_al_aro_1_3		;28b5   ; adelante, a 0x28C7: separa al jugador de su sombra
va_al_aro_1_2:
	ld (ix+00ah),01ah		;28b8   ; postura: 0x1A
	call azar		;28bc   ; un numero al azar en A
	bit 0,a		;28bf   ; bit 0 de numero al azar?
	jr z,va_al_aro_1_3		;28c1   ; no: adelante, a 0x28C7: separa al jugador de su sombra
	ld (ix+00ah),01ch		;28c3   ; postura: 0x1C
va_al_aro_1_3:
	call altura_del_salto		;28c7   ; separa al jugador de su sombra
	ld (ix+007h),006h		;28ca   ; que hace: 6
	ld hl,00000h		;28ce
	ld (08eb3h),hl		;28d1   ; guarda quien lleva el balon
	ld hl,00000h		;28d4
	ld (08eb5h),hl		;28d7   ; guarda a quien va el pase
	ld a,038h		;28da   ; 0x38, para altura del balon
	ld (08e95h),a		;28dc   ; guarda altura del balon
	call altura_del_balon		;28df   ; lo que se separa el balon de su sombra
	ld de,(08de4h)		;28e2   ; la Y de la canasta de la derecha
	ld bc,(08de6h)		;28e6   ; la X de la canasta de la derecha
	ld (08e8eh),de		;28ea   ; guarda Y del balon
	ld (08e90h),bc		;28ee   ; guarda X del balon
	ld a,00ah		;28f2   ; 0x0A, para donde esta el balon
	ld (08e85h),a		;28f4   ; guarda donde esta el balon
	xor a			;28f7   ; A a cero, para cuenta de la canasta que entra
	ld (08e87h),a		;28f8   ; guarda cuenta de la canasta que entra
	ld a,001h		;28fb   ; 1, para si el tiro entra
	ld (08eaeh),a		;28fd   ; guarda si el tiro entra
	ld a,002h		;2900   ; 2, para los puntos del tiro
	ld (08eafh),a		;2902   ; guarda los puntos del tiro
	ret			;2905   ; fin de va_al_aro_1
baja_del_aro_1:		; Hasta el suelo
	ld a,(ix+013h)		;2906   ; altura
	sub 004h		;2909   ; altura - 4
	ld (ix+013h),a		;290b   ; guarda altura
	call altura_del_salto		;290e   ; separa al jugador de su sombra
	ld a,(ix+013h)		;2911   ; altura
	or a			;2914   ; altura: es cero?
	ret nz			;2915   ; sale de baja_del_aro_1 si no es cero: altura
	ld (ix+007h),000h		;2916   ; que hace, a cero
	ret			;291a   ; fin de baja_del_aro_1
saca_1:		; Elige a quien, y saca
	ld (ix+00ah),01eh		;291b   ; postura: 0x1E
	ld a,(08eadh)		;291f   ; en que esta el juego
	cp 002h		;2922   ; en que esta el juego: saca de banda el 1?
	jr nz,saca_1_1		;2924   ; no: adelante, a 0x2929: quien lleva el equipo 1
	call pisa_la_banda		;2926   ; arriba o abajo, segun donde este
saca_1_1:
	ld a,(08c3bh)		;2929   ; quien lleva el equipo 1
	call a_quien_saca		;292c   ; lo mismo, en un saque
	ld hl,00000h		;292f
	ld (08eb5h),hl		;2932   ; guarda a quien va el pase
	ld a,(08f06h)		;2935   ; 0xFF si no pasa a nadie
	cp 0ffh		;2938   ; es 0xFF? (0xFF si no pasa a nadie)
	ret z			;293a   ; sale de saca_1 si es igual (0xFF si no pasa a nadie)
	ld de,(08f07h)		;293b   ; a quien se la pasa
	ld (08eb5h),de		;293f   ; guarda a quien va el pase
	ld iy,(08eb5h)		;2943   ; a quien va el pase
	ld (iy+006h),006h		;2947   ; cuenta propia: 6
	ld a,(08eadh)		;294b   ; en que esta el juego
	cp 002h		;294e   ; en que esta el juego: saca de banda el 1?
	jr z,saca_1_2		;2950   ; si: adelante, a 0x295E: acarreo si esta en la mitad de arriba
	ld hl,(08e90h)		;2952   ; X del balon
	ld de,00018h		;2955   ; 24: para sumarlo
	add hl,de			;2958   ; X del balon + 24: para sumarlo
	ld (08e90h),hl		;2959   ; guarda X del balon
	jr saca_1_4		;295c   ; adelante, a 0x2970: quien lleva el balon
saca_1_2:
	ld bc,00018h		;295e
	call mitad_de_arriba		;2961   ; acarreo si esta en la mitad de arriba
	jr c,saca_1_3		;2964   ; si: adelante, a 0x2969: Y del balon
	ld bc,0ffe8h		;2966   ; 24 menos, al sumarlo
saca_1_3:
	ld hl,(08e8eh)		;2969   ; Y del balon
	add hl,bc			;296c   ; Y del balon + 24 menos, al sumarlo
	ld (08e8eh),hl		;296d   ; guarda Y del balon
saca_1_4:
	ld hl,00000h		;2970
	ld (08eb3h),hl		;2973   ; guarda quien lleva el balon
	ld a,003h		;2976   ; 3, para donde esta el balon
	ld (08e85h),a		;2978   ; guarda donde esta el balon
	ld hl,08e83h		;297b   ; las marcas del balon
	res 3,(hl)		;297e   ; quita: ya ha empezado
	ld (ix+007h),004h		;2980   ; que hace: 4
	ld (ix+005h),000h		;2984   ; cuenta, a cero
	ld a,(08c3bh)		;2988   ; quien lleva el equipo 1
	call mira_al_companero		;298b   ; el que pasa se vuelve hacia quien recibe
	ret			;298e   ; fin de saca_1
bota_antes_del_libre_1:		; Hasta que se decide a tirar
	res 2,(ix+001h)		;298f   ; quita la marca: mira a la izquierda
	ld iy,00c65h		;2993   ; bota parado, a la derecha
	call anima_segun_lado		;2997   ; tres bytes mas alla si mira a la izquierda
	ld a,(ix+00ah)		;299a   ; postura
	cp 00ah		;299d   ; postura: 0x0A?
	jr z,bota_antes_del_libre_1_1		;299f   ; si: adelante, a 0x29AF: el bote
	cp 00eh		;29a1   ; postura: 0x0E?
	jr z,bota_antes_del_libre_1_1		;29a3   ; si: adelante, a 0x29AF: el bote
	cp 026h		;29a5   ; postura: 0x26?
	jr z,bota_antes_del_libre_1_1		;29a7   ; si: adelante, a 0x29AF: el bote
	cp 02ah		;29a9   ; postura: 0x2A?
	jr z,bota_antes_del_libre_1_1		;29ab   ; si: adelante, a 0x29AF: el bote
	jr bota_antes_del_libre_1_2		;29ad   ; adelante, a 0x29B7: quien lleva el equipo 1
bota_antes_del_libre_1_1:
	ld a,001h		;29af   ; en que canal: 1
	ld hl,099e7h		;29b1   ; el bote
	call pon_canal		;29b4   ; la partitura HL en el canal A
bota_antes_del_libre_1_2:
	ld a,(08c3bh)		;29b7   ; quien lleva el equipo 1
	call empieza_el_libre		;29ba   ; decide si empieza el tiro libre
	ret nc			;29bd   ; sale de bota_antes_del_libre_1 si empieza_el_libre vuelve con NC
	ld (ix+007h),007h		;29be   ; que hace: 7
	ld (ix+005h),000h		;29c2   ; cuenta, a cero
	ld (ix+008h),000h		;29c6   ; velocidad en X, a cero
	ld (ix+009h),000h		;29ca   ; velocidad en Y, a cero
	ret			;29ce   ; fin de bota_antes_del_libre_1
tira_el_libre_1:		; Tres imagenes: solo entra en la segunda
	inc (ix+005h)		;29cf   ; cuenta, uno mas
	ld (ix+00ah),010h		;29d2   ; postura: 0x10
	call altura_del_salto		;29d6   ; separa al jugador de su sombra
	ld a,(ix+005h)		;29d9   ; cuenta
	cp 003h		;29dc   ; cuenta: 3?
	jr z,tira_el_libre_1_1		;29de   ; si: adelante, a 0x29E7: si el tiro entra
	ld a,(08c3bh)		;29e0   ; quien lleva el equipo 1
	call suelta_el_libre		;29e3   ; decide si suelta el tiro libre
	ret nc			;29e6   ; sale de tira_el_libre_1 si suelta_el_libre vuelve con NC
tira_el_libre_1_1:
	xor a			;29e7   ; A a cero, para si el tiro entra
	ld (08eaeh),a		;29e8   ; guarda si el tiro entra
	ld a,(ix+005h)		;29eb   ; cuenta
	cp 002h		;29ee   ; cuenta: 2?
	jr nz,tira_el_libre_1_2		;29f0   ; no: adelante, a 0x29F7: los puntos del tiro
	ld a,001h		;29f2   ; 1, para si el tiro entra
	ld (08eaeh),a		;29f4   ; guarda si el tiro entra
tira_el_libre_1_2:
	ld a,001h		;29f7   ; 1, para los puntos del tiro
	ld (08eafh),a		;29f9   ; guarda los puntos del tiro
	ld a,(08eb0h)		;29fc   ; tiros libres que van
	inc a			;29ff   ; tiros libres que van + 1
	ld (08eb0h),a		;2a00   ; guarda tiros libres que van
	ld (ix+00ah),012h		;2a03   ; postura: 0x12
	call altura_del_salto		;2a07   ; separa al jugador de su sombra
	ld a,005h		;2a0a   ; 5, para donde esta el balon
	ld (08e85h),a		;2a0c   ; guarda donde esta el balon
	ld hl,08e83h		;2a0f   ; las marcas del balon
	res 3,(hl)		;2a12   ; quita: ya ha empezado
	ld hl,00000h		;2a14
	ld (08eb3h),hl		;2a17   ; guarda quien lleva el balon
	ld hl,00000h		;2a1a
	ld (08eb5h),hl		;2a1d   ; guarda a quien va el pase
	ld (ix+007h),000h		;2a20   ; que hace, a cero
	ret			;2a24   ; fin de tira_el_libre_1
tira_de_lejos_1:		; Desde su propio campo
	ld hl,00000h		;2a25
	ld (08eb3h),hl		;2a28   ; guarda quien lleva el balon
	ld hl,00000h		;2a2b
	ld (08eb5h),hl		;2a2e   ; guarda a quien va el pase
	ld a,005h		;2a31   ; donde esta el balon: tiro del 1
	ld (08e85h),a		;2a33   ; guarda donde esta el balon
	ld hl,08e83h		;2a36   ; las marcas del balon
	res 3,(hl)		;2a39   ; quita: ya ha empezado
	ld a,(ix+013h)		;2a3b   ; altura
	and 0f8h		;2a3e   ; altura: solo los bits de 0xF8
	add a,010h		;2a40   ; altura + 0x10
	ld (08e95h),a		;2a42   ; guarda altura del balon
	ld a,(08c3bh)		;2a45   ; quien lleva el equipo 1
	call va_a_entrar		;2a48   ; los puntos que vale el tiro, y si entra
	ld (ix+00ah),02eh		;2a4b   ; postura: 0x2E
	ld (ix+007h),000h		;2a4f   ; que hace, a cero
	ret			;2a53   ; fin de tira_de_lejos_1
ataca_1:		; El equipo 1, con el balon en manos de otro companero
	ld (ix+003h),003h		;2a54   ; estado: 3
	ld a,(08eadh)		;2a58   ; en que esta el juego
	cp 001h		;2a5b   ; en que esta el juego: se juega?
	jr z,ataca_1_1		;2a5d   ; si: adelante, a 0x2A6C: en su campo, a su sitio de salida
	cp 002h		;2a5f   ; en que esta el juego: saca de banda el 1?
	jr z,ataca_1_2		;2a61   ; si: adelante, a 0x2A70: los de quien saca de banda, segun donde este
	cp 004h		;2a63   ; en que esta el juego: saca de fondo el 1?
	jr z,ataca_1_3		;2a65   ; si: adelante, a 0x2A81: tipo
	cp 006h		;2a67   ; en que esta el juego: tiros libres del 1?
	jr z,ataca_1_4		;2a69   ; si: adelante, a 0x2A92: arriba o abajo, segun donde este
	ret			;2a6b   ; fin de ataca_1
ataca_1_1:
	call ataca_o_vuelve		;2a6c   ; en su campo, a su sitio de salida
	ret			;2a6f   ; fin de ataca_1
ataca_1_2:
	call sitios_del_saque_1		;2a70   ; los de quien saca de banda, segun donde este
	ld a,(ix+00bh)		;2a73   ; tipo
	call cuatro_bytes_de		;2a76   ; DE y BC, la entrada A de la tabla DE
	xor a			;2a79   ; A a cero, para si vale el mando
	ld (08ec1h),a		;2a7a   ; guarda si vale el mando
	call va_a		;2a7d   ; hacia la Y de DE y la X de BC
	ret			;2a80   ; fin de ataca_1
ataca_1_3:
	ld a,(ix+00bh)		;2a81   ; tipo
	ld de,00e63h		;2a84   ; sitios del saque de fondo del 1, quien ataca
	call cuatro_bytes_de		;2a87   ; DE y BC, la entrada A de la tabla DE
	xor a			;2a8a   ; A a cero, para si vale el mando
	ld (08ec1h),a		;2a8b   ; guarda si vale el mando
	call va_a		;2a8e   ; hacia la Y de DE y la X de BC
	ret			;2a91   ; fin de ataca_1
ataca_1_4:
	call pisa_la_banda		;2a92   ; arriba o abajo, segun donde este
	ld (ix+008h),008h		;2a95   ; velocidad en X: 8
	ld (ix+00ah),001h		;2a99   ; postura: 1
	ret			;2a9d   ; fin de ataca_1
defiende_1:		; El equipo 1, con el balon en manos del otro equipo
	ld (ix+003h),004h		;2a9e   ; estado: 4
	ld a,(ix+007h)		;2aa2   ; que hace
	cp 001h		;2aa5   ; que hace: 1?
	jp z,vuelve_a_su_campo_1		;2aa7   ; si: A su sitio, un rato
	ld a,(08eadh)		;2aaa   ; en que esta el juego
	cp 001h		;2aad   ; en que esta el juego: se juega?
	jr z,defiende_jugando_1		;2aaf   ; si: robar, marcar o ir a por el
	cp 003h		;2ab1   ; en que esta el juego: saca de banda el 2?
	jp z,defiende_la_banda_1		;2ab3   ; si: los sitios contra el saque de banda
	cp 005h		;2ab6   ; en que esta el juego: saca de fondo el 2?
	jp z,defiende_el_fondo_1		;2ab8   ; si: los sitios contra el saque de fondo
	cp 007h		;2abb   ; en que esta el juego: tiros libres del 2?
	jp z,espera_el_libre_1		;2abd   ; si: quieto en la banda
	ret			;2ac0   ; fin de defiende_1
defiende_jugando_1:		; Robar, marcar o ir a por el
	ld a,(08ec2h)		;2ac1   ; cuenta antes de volver a robar
	inc a			;2ac4   ; cuenta antes de volver a robar + 1
	ld (08ec2h),a		;2ac5   ; guarda cuenta antes de volver a robar
	cp 006h		;2ac8   ; cuenta antes de volver a robar: 6?
	jr c,defiende_jugando_1_3		;2aca   ; si: adelante, a 0x2B41: quien lleva el equipo 1
	ld a,006h		;2acc   ; tope de la cuenta: 6
	ld (08ec2h),a		;2ace   ; guarda cuenta antes de volver a robar
	ld a,(08c3bh)		;2ad1   ; quien lleva el equipo 1
	call intenta_robar		;2ad4   ; el MSX, segun la dificultad
	jr nc,defiende_jugando_1_3		;2ad7   ; no: adelante, a 0x2B41: quien lleva el equipo 1
	ld a,(08e95h)		;2ad9   ; altura del balon
	cp 011h		;2adc   ; altura del balon: 0x11?
	jr nc,defiende_jugando_1_3		;2ade   ; no: adelante, a 0x2B41: quien lleva el equipo 1
	call alcanza_el_balon_ajeno		;2ae0   ; lo mismo, con mas margen
	jr nc,defiende_jugando_1_3		;2ae3   ; no: adelante, a 0x2B41: quien lleva el equipo 1
	ld iy,(08eb3h)		;2ae5   ; quien lleva el balon
	call estan_de_cara		;2ae9   ; acarreo si se miran el uno al otro
	jr nc,defiende_jugando_1_3		;2aec   ; no: adelante, a 0x2B41: quien lleva el equipo 1
	call azar		;2aee   ; un numero al azar en A
	cp 019h		;2af1   ; 25 de cada 256 son PERSONAL
	jr c,defiende_jugando_1_2		;2af3   ; si: adelante, a 0x2B1F: PERSONAL
	ld (ix+00ah),01eh		;2af5   ; postura: 0x1E
	bit 2,(ix+001h)		;2af9   ; mira a la izquierda?
	jr z,defiende_jugando_1_1		;2afd   ; no: adelante, a 0x2B03: cuenta antes de volver a robar
	ld (ix+00ah),01fh		;2aff   ; postura: 0x1F
defiende_jugando_1_1:
	xor a			;2b03   ; A a cero, para cuenta antes de volver a robar
	ld (08ec2h),a		;2b04   ; guarda cuenta antes de volver a robar
	ld hl,09a67h		;2b07   ; el robo
	call pon_efecto_libre		;2b0a   ; en el primer canal callado
	ld a,001h		;2b0d   ; 1, para donde esta el balon
	ld (08e85h),a		;2b0f   ; guarda donde esta el balon
	push ix		;2b12   ; IX pasa a HL
	pop hl			;2b14   ; y ya esta en HL
	ld (08eb3h),hl		;2b15   ; guarda quien lleva el balon
	ld hl,00000h		;2b18
	ld (08eb5h),hl		;2b1b   ; guarda a quien va el pase
	ret			;2b1e   ; fin de defiende_jugando_1
defiende_jugando_1_2:
	ld hl,01293h		;2b1f   ; PERSONAL
	call pon_aviso		;2b22   ; un cartel
	xor a			;2b25   ; A a cero, para donde esta el balon
	ld (08e85h),a		;2b26   ; guarda donde esta el balon
	ld (08e95h),a		;2b29   ; guarda altura del balon
	call tiros_libres		;2b2c   ; el balon, a la linea del tiro libre del otro equipo
	ld hl,00000h		;2b2f
	ld (08eb3h),hl		;2b32   ; guarda quien lleva el balon
	ld hl,00000h		;2b35
	ld (08eb5h),hl		;2b38   ; guarda a quien va el pase
	ld a,007h		;2b3b   ; 7, para en que esta el juego
	ld (08eadh),a		;2b3d   ; guarda en que esta el juego
	ret			;2b40   ; fin de defiende_jugando_1
defiende_jugando_1_3:
	ld a,(08c3bh)		;2b41   ; quien lleva el equipo 1
	call que_defienda_solo		;2b44   ; acarreo si lo lleva el MSX
	jr nc,defiende_jugando_1_5		;2b47   ; no: adelante, a 0x2B5A: Z si
	call lo_lleva_mi_par		;2b49   ; Z si el balon lo tiene el que le toca marcar
	jr z,defiende_jugando_1_4		;2b4c   ; si: adelante, a 0x2B56: A 24 puntos por delante
	call marca_a_su_par		;2b4e   ; se pone entre el y el balon
	ld (ix+007h),001h		;2b51   ; que hace: 1
	ret			;2b55   ; fin de defiende_jugando_1
defiende_jugando_1_4:
	call se_pega_a_quien_lo_lleva		;2b56   ; A 24 puntos por delante
	ret			;2b59   ; fin de defiende_jugando_1
defiende_jugando_1_5:
	call soy_el_que_mas_cerca_esta		;2b5a   ; Z si, de los que defienden, es el mas cercano al balon
	jp nz,marca_a_su_par		;2b5d   ; no: se pone entre el y el balon
	ld a,0ffh		;2b60   ; el mando vale
	ld (08ec1h),a		;2b62   ; guarda si vale el mando
	call anda		;2b65   ; un paso, y la postura que toca
	ld a,(08c3bh)		;2b68   ; quien lleva el equipo 1
	call quiere_robar		;2b6b   ; el jugador, con el boton recien pulsado
	ret nc			;2b6e   ; sale de defiende_jugando_1 si quiere_robar vuelve con NC
	ld (ix+00ah),020h		;2b6f   ; postura: 0x20
	bit 2,(ix+001h)		;2b73   ; mira a la izquierda?
	jr z,defiende_jugando_1_6		;2b77   ; no: adelante, a 0x2B7D: altura del balon
	ld (ix+00ah),021h		;2b79   ; postura: 0x21
defiende_jugando_1_6:
	ld a,(08e95h)		;2b7d   ; altura del balon
	cp 011h		;2b80   ; altura del balon: 0x11?
	jp nc,salta_a_por_el		;2b82   ; no: un salto con los brazos arriba
	call alcanza_el_balon_ajeno		;2b85   ; lo mismo, con mas margen
	ret nc			;2b88   ; sale de defiende_jugando_1 si alcanza_el_balon_ajeno vuelve con NC
	ld iy,(08eb3h)		;2b89   ; quien lleva el balon
	call misma_linea		;2b8d   ; Z si tienen la misma Y
	ret nz			;2b90   ; sale de defiende_jugando_1 si misma_linea vuelve con NZ
	ld iy,(08eb3h)		;2b91   ; quien lleva el balon
	call estan_de_cara		;2b95   ; acarreo si se miran el uno al otro
	jr c,defiende_jugando_1_7		;2b98   ; si: adelante, a 0x2BC2: cuenta antes de volver a robar
	call azar		;2b9a   ; un numero al azar en A
	cp 032h		;2b9d   ; numero al azar: 0x32?
	ret nc			;2b9f   ; sale de defiende_jugando_1 si es mayor o igual (un numero al azar en A)
	ld hl,01293h		;2ba0   ; PERSONAL
	call pon_aviso		;2ba3   ; un cartel
	xor a			;2ba6   ; A a cero, para donde esta el balon
	ld (08e85h),a		;2ba7   ; guarda donde esta el balon
	ld (08e95h),a		;2baa   ; guarda altura del balon
	call tiros_libres		;2bad   ; el balon, a la linea del tiro libre del otro equipo
	ld hl,00000h		;2bb0
	ld (08eb3h),hl		;2bb3   ; guarda quien lleva el balon
	ld hl,00000h		;2bb6
	ld (08eb5h),hl		;2bb9   ; guarda a quien va el pase
	ld a,007h		;2bbc   ; 7, para en que esta el juego
	ld (08eadh),a		;2bbe   ; guarda en que esta el juego
	ret			;2bc1   ; fin de defiende_jugando_1
defiende_jugando_1_7:
	xor a			;2bc2   ; A a cero, para cuenta antes de volver a robar
	ld (08ec2h),a		;2bc3   ; guarda cuenta antes de volver a robar
	ld hl,09a67h		;2bc6   ; el robo
	call pon_efecto_libre		;2bc9   ; en el primer canal callado
	ld (ix+00ah),01eh		;2bcc   ; postura: 0x1E
	bit 2,(ix+001h)		;2bd0   ; mira a la izquierda?
	jr z,defiende_jugando_1_8		;2bd4   ; no: adelante, a 0x2BDA: donde esta el balon
	ld (ix+00ah),01fh		;2bd6   ; postura: 0x1F
defiende_jugando_1_8:
	ld a,001h		;2bda   ; 1, para donde esta el balon
	ld (08e85h),a		;2bdc   ; guarda donde esta el balon
	push ix		;2bdf   ; IX pasa a HL
	pop hl			;2be1   ; y ya esta en HL
	ld (08eb3h),hl		;2be2   ; guarda quien lleva el balon
	ld hl,00000h		;2be5
	ld (08eb5h),hl		;2be8   ; guarda a quien va el pase
	ret			;2beb   ; fin de defiende_jugando_1
defiende_la_banda_1:		; Los sitios contra el saque de banda
	call sitios_del_saque_2		;2bec   ; los de quien defiende el saque de banda
	ld a,(ix+00bh)		;2bef   ; tipo
	call cuatro_bytes_de		;2bf2   ; DE y BC, la entrada A de la tabla DE
	xor a			;2bf5   ; A a cero, para si vale el mando
	ld (08ec1h),a		;2bf6   ; guarda si vale el mando
	call va_a		;2bf9   ; hacia la Y de DE y la X de BC
	ret			;2bfc   ; fin de defiende_la_banda_1
defiende_el_fondo_1:		; Los sitios contra el saque de fondo
	ld a,(ix+00bh)		;2bfd   ; tipo
	ld de,00e9fh		;2c00   ; sitios del saque de fondo del 2, quien defiende
	call cuatro_bytes_de		;2c03   ; DE y BC, la entrada A de la tabla DE
	xor a			;2c06   ; A a cero, para si vale el mando
	ld (08ec1h),a		;2c07   ; guarda si vale el mando
	call va_a		;2c0a   ; hacia la Y de DE y la X de BC
	ret			;2c0d   ; fin de defiende_el_fondo_1
espera_el_libre_1:		; Quieto en la banda
	call pisa_la_banda		;2c0e   ; arriba o abajo, segun donde este
	ld (ix+008h),0f8h		;2c11   ; velocidad en X: 0xF8
	ld (ix+00ah),005h		;2c15   ; postura: 5
	ret			;2c19   ; fin de espera_el_libre_1
vuelve_a_su_campo_1:		; A su sitio, un rato
	call azar		;2c1a   ; un numero al azar en A
	cp 028h		;2c1d   ; numero al azar: 0x28?
	jr nc,vuelve_a_su_campo_1_1		;2c1f   ; no: adelante, a 0x2C2B: si vale el mando
	call en_que_campo		;2c21   ; 0 en el propio, 1 en el del contrario
	or a			;2c24   ; el campo: es cero?
	jr z,vuelve_a_su_campo_1_1		;2c25   ; si: adelante, a 0x2C2B: si vale el mando
	ld (ix+007h),000h		;2c27   ; que hace, a cero
vuelve_a_su_campo_1_1:
	xor a			;2c2b   ; A a cero, para si vale el mando
	ld (08ec1h),a		;2c2c   ; guarda si vale el mando
	call anda		;2c2f   ; un paso, y la postura que toca
	ret nc			;2c32   ; sale de vuelve_a_su_campo_1 si anda vuelve con NC
	ld (ix+007h),000h		;2c33   ; que hace, a cero
	ret			;2c37   ; fin de vuelve_a_su_campo_1
t_jugador_2:		; De que se ocupa cada uno del equipo 2
	ld a,(08eadh)		;2c38   ; en que esta el juego
	or a			;2c3b   ; en que esta el juego: es cero?
	jr nz,t_jugador_2_1		;2c3c   ; no: adelante, a 0x2C43: que hace
	ld (ix+003h),000h		;2c3e   ; estado, a cero
	ret			;2c42   ; fin de t_jugador_2
t_jugador_2_1:
	ld a,(ix+007h)		;2c43   ; que hace
	or a			;2c46   ; que hace: es cero?
	ret nz			;2c47   ; sale de t_jugador_2 si no es cero: que hace
	ld a,(08e85h)		;2c48   ; donde esta el balon
	cp 002h		;2c4b   ; donde esta el balon: lo lleva el 2?
	jr nz,t_jugador_2_2		;2c4d   ; no: adelante, a 0x2C63: estado: 4
	ld (ix+003h),002h		;2c4f   ; estado: 2
	push ix		;2c53   ; IX pasa a HL
	pop hl			;2c55   ; y ya esta en HL
	ld de,(08eb3h)		;2c56   ; quien lleva el balon
	or a			;2c5a   ; sin acarreo, para restar bien
	sbc hl,de		;2c5b   ; HL - quien lleva el balon
	ret z			;2c5d   ; sale de t_jugador_2 si es cero
	ld (ix+003h),003h		;2c5e   ; estado: 3
	ret			;2c62   ; fin de t_jugador_2
t_jugador_2_2:
	cp 001h		;2c63   ; donde esta el balon: lo lleva el 1?
	jr nz,t_jugador_2_3		;2c65   ; no: adelante, a 0x2C6C: estado: 1
	ld (ix+003h),004h		;2c67   ; estado: 4
	ret			;2c6b   ; fin de t_jugador_2
t_jugador_2_3:
	ld (ix+003h),001h		;2c6c   ; estado: 1
	ret			;2c70   ; fin de t_jugador_2
salida_2:		; El equipo 2, a sus sitios del salto inicial
	ld (ix+003h),000h		;2c71   ; estado, a cero
	ld a,(ix+00bh)		;2c75   ; tipo
	ld de,00c6bh		;2c78   ; los sitios del salto inicial
	call cuatro_bytes_de		;2c7b   ; DE y BC, la entrada A de la tabla DE
	ld (ix+01ah),e		;2c7e   ; guarda Y a la que va
	ld (ix+01bh),d		;2c81   ; guarda Y a la que va, byte alto
	ld (ix+016h),c		;2c84   ; guarda X a la que va
	ld (ix+017h),b		;2c87   ; guarda X a la que va, byte alto
	xor a			;2c8a   ; A a cero, para si vale el mando
	ld (08ec1h),a		;2c8b   ; guarda si vale el mando
	call va_a		;2c8e   ; hacia la Y de DE y la X de BC
	ret nc			;2c91   ; sale de salida_2 si va_a vuelve con NC
	call azar		;2c92   ; un numero al azar en A
	and 007h		;2c95   ; numero al azar: solo los bits de 7
	inc a			;2c97   ; numero al azar + 1
	ld (08eb2h),a		;2c98   ; guarda pases que quiere dar antes de tirar
	ret			;2c9b   ; fin de salida_2
libre_2:		; El balon no es de nadie, o va por el aire
	ld (ix+003h),001h		;2c9c   ; estado: 1
	ld a,(ix+007h)		;2ca0   ; que hace
	or a			;2ca3   ; que hace: es cero?
	jr z,libre_2_1		;2ca4   ; si: adelante, a 0x2CBA: donde esta el balon
	cp 001h		;2ca6   ; que hace: 1?
	jp z,salta_en_el_centro_2		;2ca8   ; si: sube a por el salto entre dos
	cp 002h		;2cab   ; que hace: 2?
	jp z,baja_del_salto_2		;2cad   ; si: Y espera
	cp 003h		;2cb0   ; que hace: 3?
	jp z,libre_a_favor_2		;2cb2   ; si: A su sitio, para tirar el tiro libre
	cp 004h		;2cb5   ; que hace: 4?
	jp z,libre_en_contra_2		;2cb7   ; si: A su sitio, para defender el tiro libre
libre_2_1:
	ld a,(08e85h)		;2cba   ; donde esta el balon
	cp 00bh		;2cbd   ; donde esta el balon: salto entre dos?
	jr nz,libre_2_2		;2cbf   ; no: adelante, a 0x2CD9: en que esta el juego
	ld iy,08d0ch		;2cc1   ; la ficha del primero del equipo 2
	call soy_el_mas_cercano		;2cc5   ; Z si es el del equipo que esta mas cerca del balon
	ret nz			;2cc8   ; sale de libre_2 si soy_el_mas_cercano vuelve con NZ
	ld (ix+007h),001h		;2cc9   ; que hace: 1
	ld (ix+013h),000h		;2ccd   ; altura, a cero
	ld (ix+00ah),013h		;2cd1   ; postura: 0x13
	call altura_del_salto		;2cd5   ; separa al jugador de su sombra
	ret			;2cd8   ; fin de libre_2
libre_2_2:
	or a			;2cd9   ; donde esta el balon: es cero?
	jr nz,libre_2_5		;2cda   ; no: adelante, a 0x2D08
	ld a,(08eadh)		;2cdc   ; en que esta el juego
	cp 001h		;2cdf   ; en que esta el juego: se juega?
	jp z,balon_a_la_vista_2		;2ce1   ; si: el mas cercano va a por el
	cp 003h		;2ce4   ; en que esta el juego: saca de banda el 2?
	jp z,balon_a_la_vista_2		;2ce6   ; si: el mas cercano va a por el
	cp 005h		;2ce9   ; en que esta el juego: saca de fondo el 2?
	jp z,balon_a_la_vista_2		;2ceb   ; si: el mas cercano va a por el
	cp 007h		;2cee   ; en que esta el juego: tiros libres del 2?
	jr nz,libre_2_3		;2cf0   ; no: adelante, a 0x2CF7: que hace: 4
	ld (ix+007h),003h		;2cf2   ; que hace: 3
	ret			;2cf6   ; fin de libre_2
libre_2_3:
	cp 006h		;2cf7   ; en que esta el juego: tiros libres del 1?
	jr nz,libre_2_4		;2cf9   ; no: adelante, a 0x2D00: quieto, a la derecha
	ld (ix+007h),004h		;2cfb   ; que hace: 4
	ret			;2cff   ; fin de libre_2
libre_2_4:
	ld iy,00c5fh		;2d00   ; quieto, a la derecha
	call anima_segun_lado		;2d04   ; tres bytes mas alla si mira a la izquierda
	ret			;2d07   ; fin de libre_2
libre_2_5:
	cp 004h		;2d08   ; donde esta el balon: pase del 2?
	jr nz,libre_2_6		;2d0a   ; no: adelante, a 0x2D0F
	jp pasan_los_mios_2		;2d0c   ; si es para el, lo coge
libre_2_6:
	cp 003h		;2d0f   ; donde esta el balon: pase del 1?
	jr nz,libre_2_7		;2d11   ; no: adelante, a 0x2D16: en que esta el juego
	jp pasan_los_otros_2		;2d13   ; si esta cerca, intenta cortarlo
libre_2_7:
	cp 006h		;2d16   ; donde esta el balon: tiro del 2?
	jr nz,libre_2_8		;2d18   ; no: adelante, a 0x2D23: en que esta el juego
	ld a,(08eadh)		;2d1a   ; en que esta el juego
	cp 007h		;2d1d   ; en que esta el juego: tiros libres del 2?
	jp nz,balon_a_la_vista_2		;2d1f   ; no: el mas cercano va a por el
	ret			;2d22   ; fin de libre_2
libre_2_8:
	cp 005h		;2d23   ; donde esta el balon: tiro del 1?
	jr nz,libre_2_9		;2d25   ; no: adelante, a 0x2D30
	ld a,(08eadh)		;2d27   ; en que esta el juego
	cp 006h		;2d2a   ; en que esta el juego: tiros libres del 1?
	jp nz,balon_a_la_vista_2		;2d2c   ; no: el mas cercano va a por el
	ret			;2d2f   ; fin de libre_2
libre_2_9:
	cp 008h		;2d30   ; donde esta el balon: rebote a la izquierda?
	jr nz,libre_2_10		;2d32   ; no: adelante, a 0x2D37
	jp balon_a_la_vista_2		;2d34   ; el mas cercano va a por el
libre_2_10:
	cp 007h		;2d37   ; donde esta el balon: rebote a la derecha?
	jr nz,libre_2_11		;2d39   ; no: adelante, a 0x2D3E: quieto, a la derecha
	jp balon_a_la_vista_2		;2d3b   ; el mas cercano va a por el
libre_2_11:
	cp 00ah		;2d3e   ; donde esta el balon: entra a la derecha?
	jr nz,libre_2_12		;2d40   ; no: adelante, a 0x2D4A: quieto, a la derecha
	ld iy,00c5fh		;2d42   ; quieto, a la derecha
	call anima_segun_lado		;2d46   ; tres bytes mas alla si mira a la izquierda
	ret			;2d49   ; fin de libre_2
libre_2_12:
	cp 009h		;2d4a   ; donde esta el balon: entra a la izquierda?
	jr nz,libre_2_13		;2d4c   ; no: adelante, a 0x2D56: altura
	ld iy,00c5fh		;2d4e   ; quieto, a la derecha
	call anima_segun_lado		;2d52   ; tres bytes mas alla si mira a la izquierda
	ret			;2d55   ; fin de libre_2
libre_2_13:
	ret			;2d56   ; fin de libre_2
salta_en_el_centro_2:		; Sube a por el salto entre dos
	ld a,(ix+013h)		;2d57   ; altura
	add a,002h		;2d5a   ; altura + 2
	ld (ix+013h),a		;2d5c   ; guarda altura
	call altura_del_salto		;2d5f   ; separa al jugador de su sombra
	ld a,(ix+013h)		;2d62   ; altura
	cp 004h		;2d65   ; altura: 4?
	ret c			;2d67   ; sale de salta_en_el_centro_2 si es menor (altura)
	ld a,(08c3ch)		;2d68   ; quien lleva el equipo 2
	call toca_en_el_salto		;2d6b   ; quien da al balon en el salto entre dos
	jr nc,salta_en_el_centro_2_2		;2d6e   ; no: adelante, a 0x2D8C: altura
	ld a,(ix+013h)		;2d70   ; altura
	cp 006h		;2d73   ; altura: 6?
	jr c,salta_en_el_centro_2_1		;2d75   ; si: adelante, a 0x2D81: que hace: 2
	ld a,007h		;2d77   ; 7, para donde esta el balon
	ld (08e85h),a		;2d79   ; guarda donde esta el balon
	ld hl,08e83h		;2d7c   ; las marcas del balon
	res 3,(hl)		;2d7f   ; quita: ya ha empezado
salta_en_el_centro_2_1:
	ld (ix+007h),002h		;2d81   ; que hace: 2
	ld (ix+00ah),016h		;2d85   ; postura: 0x16
	jp altura_del_salto		;2d89   ; separa al jugador de su sombra
salta_en_el_centro_2_2:
	ld a,(ix+013h)		;2d8c   ; altura
	cp 008h		;2d8f   ; altura: 8?
	ret c			;2d91   ; sale de salta_en_el_centro_2 si es menor (altura)
	ld (ix+007h),002h		;2d92   ; que hace: 2
	ret			;2d96   ; fin de salta_en_el_centro_2
baja_del_salto_2:		; Y espera
	ld a,(ix+013h)		;2d97   ; altura
	or a			;2d9a   ; altura: es cero?
	jr z,baja_del_salto_2_1		;2d9b   ; si: adelante, a 0x2DA6: parado, mirando a donde miraba
	sub 002h		;2d9d   ; altura - 2
	ld (ix+013h),a		;2d9f   ; guarda altura
	call altura_del_salto		;2da2   ; separa al jugador de su sombra
	ret			;2da5   ; fin de baja_del_salto_2
baja_del_salto_2_1:
	call espera_quieto		;2da6   ; parado, mirando a donde miraba
	ld a,(08e85h)		;2da9   ; donde esta el balon
	cp 00bh		;2dac   ; donde esta el balon: salto entre dos?
	ret z			;2dae   ; sale de baja_del_salto_2 si es igual (donde esta el balon)
	ld (ix+007h),000h		;2daf   ; que hace, a cero
	ret			;2db3   ; fin de baja_del_salto_2
pasan_los_mios_2:		; Si es para el, lo coge
	push ix		;2db4   ; IX pasa a HL
	pop hl			;2db6   ; y ya esta en HL
	ld de,(08eb5h)		;2db7   ; a quien va el pase
	or a			;2dbb   ; sin acarreo, para restar bien
	sbc hl,de		;2dbc   ; HL - a quien va el pase
	jr z,pasan_los_mios_2_1		;2dbe   ; si: adelante, a 0x2DC9: acarreo si lo toca
	call alcanza_el_balon		;2dc0   ; acarreo si lo toca
	jr c,pasan_los_mios_2_2		;2dc3   ; si: adelante, a 0x2DE2: se vuelve hacia el lado del balon
	call ataca_o_vuelve		;2dc5   ; en su campo, a su sitio de salida
	ret			;2dc8   ; fin de pasan_los_mios_2
pasan_los_mios_2_1:
	call alcanza_el_balon		;2dc9   ; acarreo si lo toca
	jr c,pasan_los_mios_2_2		;2dcc   ; si: adelante, a 0x2DE2: se vuelve hacia el lado del balon
	ld a,(08c3ch)		;2dce   ; quien lleva el equipo 2
	call que_defienda_solo		;2dd1   ; acarreo si lo lleva el MSX
	jp nc,va_a_por_el_balon		;2dd4   ; no: con el mando, si se esta jugando
	call bajo_el_aro		;2dd7   ; acarreo si esta a menos de 24 puntos de la canasta
	ret c			;2dda   ; sale de pasan_los_mios_2 si bajo_el_aro vuelve con C
	call cerca_por_el_fondo		;2ddb   ; acarreo si esta casi debajo y en la misma linea
	ret c			;2dde   ; sale de pasan_los_mios_2 si cerca_por_el_fondo vuelve con C
	jp va_a_por_el_balon		;2ddf   ; con el mando, si se esta jugando
pasan_los_mios_2_2:
	call mira_al_balon		;2de2   ; se vuelve hacia el lado del balon
	ld (ix+00ah),01eh		;2de5   ; postura: 0x1E
	bit 2,(ix+001h)		;2de9   ; mira a la izquierda?
	jr z,pasan_los_mios_2_3		;2ded   ; no: adelante, a 0x2DF3: donde esta el balon
	ld (ix+00ah),01fh		;2def   ; postura: 0x1F
pasan_los_mios_2_3:
	ld a,002h		;2df3   ; 2, para donde esta el balon
	ld (08e85h),a		;2df5   ; guarda donde esta el balon
	push ix		;2df8   ; IX pasa a HL
	pop hl			;2dfa   ; y ya esta en HL
	ld (08eb3h),hl		;2dfb   ; guarda quien lleva el balon
	ld hl,00000h		;2dfe
	ld (08eb5h),hl		;2e01   ; guarda a quien va el pase
	ret			;2e04   ; fin de pasan_los_mios_2
pasan_los_otros_2:		; Si esta cerca, intenta cortarlo
	ld iy,08d0ch		;2e05   ; la ficha del primero del equipo 2
	call soy_el_mas_cercano		;2e09   ; Z si es el del equipo que esta mas cerca del balon
	jr z,pasan_los_otros_2_1		;2e0c   ; si: adelante, a 0x2E11: con el mando, si se esta jugando
	jp marca_a_su_par		;2e0e   ; se pone entre el y el balon
pasan_los_otros_2_1:
	call va_a_por_el_balon		;2e11   ; con el mando, si se esta jugando
	ld a,(08c3ch)		;2e14   ; quien lleva el equipo 2
	call corta_el_pase		;2e17   ; decide si salta a por un pase del otro equipo
	ret nc			;2e1a   ; sale de pasan_los_otros_2 si corta_el_pase vuelve con NC
	call mira_al_balon		;2e1b   ; se vuelve hacia el lado del balon
	ld (ix+013h),000h		;2e1e   ; altura, a cero
	ld (ix+00ah),012h		;2e22   ; postura: 0x12
	bit 2,(ix+001h)		;2e26   ; mira a la izquierda?
	jr z,pasan_los_otros_2_2		;2e2a   ; no: adelante, a 0x2E30: separa al jugador de su sombra
	ld (ix+00ah),013h		;2e2c   ; postura: 0x13
pasan_los_otros_2_2:
	call altura_del_salto		;2e30   ; separa al jugador de su sombra
	call alcanza_el_balon		;2e33   ; acarreo si lo toca
	ret nc			;2e36   ; sale de pasan_los_otros_2 si alcanza_el_balon vuelve con NC
	ld a,002h		;2e37   ; 2, para donde esta el balon
	ld (08e85h),a		;2e39   ; guarda donde esta el balon
	push ix		;2e3c   ; IX pasa a HL
	pop hl			;2e3e   ; y ya esta en HL
	ld (08eb3h),hl		;2e3f   ; guarda quien lleva el balon
	ld hl,00000h		;2e42
	ld (08eb5h),hl		;2e45   ; guarda a quien va el pase
	ret			;2e48   ; fin de pasan_los_otros_2
balon_a_la_vista_2:		; El mas cercano va a por el
	ld iy,08d0ch		;2e49   ; la ficha del primero del equipo 2
	call soy_el_mas_cercano		;2e4d   ; Z si es el del equipo que esta mas cerca del balon
	jp nz,espera_quieto		;2e50   ; no: parado, mirando a donde miraba
	ld a,(08e95h)		;2e53   ; altura del balon
	cp 011h		;2e56   ; altura del balon: 0x11?
	jr nc,balon_a_la_vista_2_3		;2e58   ; no: adelante, a 0x2E9C: donde esta el balon
	call alcanza_el_balon		;2e5a   ; acarreo si lo toca
	jr nc,balon_a_la_vista_2_2		;2e5d   ; no: adelante, a 0x2E98: con el mando, si se esta jugando
	ld hl,(08e8eh)		;2e5f   ; Y del balon
	ld (ix+00ch),l		;2e62   ; guarda Y
	ld (ix+00dh),h		;2e65   ; guarda Y, byte alto
	ld hl,(08e90h)		;2e68   ; X del balon
	ld de,0fff8h		;2e6b   ; 8 menos, al sumarlo
	add hl,de			;2e6e   ; X del balon + 8 menos, al sumarlo
	ld (ix+00eh),l		;2e6f   ; guarda X
	ld (ix+00fh),h		;2e72   ; guarda X, byte alto
	call mira_al_balon		;2e75   ; se vuelve hacia el lado del balon
	ld (ix+00ah),01eh		;2e78   ; postura: 0x1E
	bit 2,(ix+001h)		;2e7c   ; mira a la izquierda?
	jr z,balon_a_la_vista_2_1		;2e80   ; no: adelante, a 0x2E86: donde esta el balon
	ld (ix+00ah),01fh		;2e82   ; postura: 0x1F
balon_a_la_vista_2_1:
	ld a,002h		;2e86   ; 2, para donde esta el balon
	ld (08e85h),a		;2e88   ; guarda donde esta el balon
	push ix		;2e8b   ; IX pasa a HL
	pop hl			;2e8d   ; y ya esta en HL
	ld (08eb3h),hl		;2e8e   ; guarda quien lleva el balon
	ld hl,00000h		;2e91
	ld (08eb5h),hl		;2e94   ; guarda a quien va el pase
	ret			;2e97   ; fin de balon_a_la_vista_2
balon_a_la_vista_2_2:
	call va_a_por_el_balon		;2e98   ; con el mando, si se esta jugando
	ret			;2e9b   ; fin de balon_a_la_vista_2
balon_a_la_vista_2_3:
	ld a,(08e85h)		;2e9c   ; donde esta el balon
	cp 006h		;2e9f   ; donde esta el balon: tiro del 2?
	jp z,va_a_por_el_balon		;2ea1   ; si: con el mando, si se esta jugando
	ld a,(08c3ch)		;2ea4   ; quien lleva el equipo 2
	call salta_al_rebote		;2ea7   ; decide si salta a por un balon alto
	jp nc,va_a_por_el_balon		;2eaa   ; no: con el mando, si se esta jugando
	call salta_a_por_el		;2ead   ; un salto con los brazos arriba
	ld a,(08e95h)		;2eb0   ; altura del balon
	cp 038h		;2eb3   ; altura del balon: 0x38?
	ret nc			;2eb5   ; sale de balon_a_la_vista_2 si es mayor o igual (altura del balon)
	call alcanza_el_balon		;2eb6   ; acarreo si lo toca
	ret nc			;2eb9   ; sale de balon_a_la_vista_2 si alcanza_el_balon vuelve con NC
	ld a,002h		;2eba   ; 2, para donde esta el balon
	ld (08e85h),a		;2ebc   ; guarda donde esta el balon
	push ix		;2ebf   ; IX pasa a HL
	pop hl			;2ec1   ; y ya esta en HL
	ld (08eb3h),hl		;2ec2   ; guarda quien lleva el balon
	ld hl,00000h		;2ec5
	ld (08eb5h),hl		;2ec8   ; guarda a quien va el pase
	ret			;2ecb   ; fin de balon_a_la_vista_2
libre_a_favor_2:		; A su sitio, para tirar el tiro libre
	ld a,(ix+00bh)		;2ecc   ; tipo
	sub 005h		;2ecf   ; tipo - 5
	ld de,00e4fh		;2ed1   ; sitios del tiro libre del 2, quien ataca
	call cuatro_bytes_de		;2ed4   ; DE y BC, la entrada A de la tabla DE
	xor a			;2ed7   ; A a cero, para si vale el mando
	ld (08ec1h),a		;2ed8   ; guarda si vale el mando
	call va_a		;2edb   ; hacia la Y de DE y la X de BC
	call en_su_sitio_del_libre_2		;2ede   ; acarreo si estan todos, para el tiro libre del equipo 2
	ret nc			;2ee1   ; sale de libre_a_favor_2 si en_su_sitio_del_libre_2 vuelve con NC
	ld (ix+007h),000h		;2ee2   ; que hace, a cero
	ld a,(ix+00bh)		;2ee6   ; tipo
	cp 005h		;2ee9   ; tipo: 5?
	ret nz			;2eeb   ; sale de libre_a_favor_2 si no es igual (tipo)
	ld a,002h		;2eec   ; 2, para donde esta el balon
	ld (08e85h),a		;2eee   ; guarda donde esta el balon
	push ix		;2ef1   ; IX pasa a HL
	pop hl			;2ef3   ; y ya esta en HL
	ld (08eb3h),hl		;2ef4   ; guarda quien lleva el balon
	ld hl,00000h		;2ef7
	ld (08eb5h),hl		;2efa   ; guarda a quien va el pase
	ret			;2efd   ; fin de libre_a_favor_2
libre_en_contra_2:		; A su sitio, para defender el tiro libre
	ld a,(ix+00bh)		;2efe   ; tipo
	sub 005h		;2f01   ; tipo - 5
	ld de,00e27h		;2f03   ; sitios del tiro libre del 1, quien defiende
	call cuatro_bytes_de		;2f06   ; DE y BC, la entrada A de la tabla DE
	xor a			;2f09   ; A a cero, para si vale el mando
	ld (08ec1h),a		;2f0a   ; guarda si vale el mando
	call va_a		;2f0d   ; hacia la Y de DE y la X de BC
	jr c,libre_en_contra_2_1		;2f10   ; si: adelante, a 0x2F13: que hace, a cero
	ret			;2f12   ; fin de libre_en_contra_2
libre_en_contra_2_1:
	ld (ix+007h),000h		;2f13   ; que hace, a cero
	ret			;2f17   ; fin de libre_en_contra_2
con_balon_2:		; El del equipo 2 que lo lleva
	ld a,(ix+007h)		;2f18   ; que hace
	or a			;2f1b   ; que hace: es cero?
	jr z,con_balon_2_1		;2f1c   ; si: adelante, a 0x2F46: en que esta el juego
	cp 001h		;2f1e   ; que hace: 1?
	jp z,sube_a_tirar_2		;2f20   ; si: cuatro puntos mas alto cada imagen
	cp 002h		;2f23   ; que hace: 2?
	jp z,baja_sin_tirar_2		;2f25   ; si: si cae con el balon, DOBLES
	cp 003h		;2f28   ; que hace: 3?
	jp z,acaba_de_pasar_2		;2f2a   ; si: los brazos por delante, cuatro imagenes
	cp 004h		;2f2d   ; que hace: 4?
	jp z,acaba_de_sacar_2		;2f2f   ; si: Y empieza el juego
	cp 005h		;2f32   ; que hace: 5?
	jp z,va_al_aro_2		;2f34   ; si: mate o bandeja
	cp 006h		;2f37   ; que hace: 6?
	jp z,baja_del_aro_2		;2f39   ; si: hasta el suelo
	cp 007h		;2f3c   ; que hace: 7?
	jp z,tira_el_libre_2		;2f3e   ; si: tres imagenes
	cp 008h		;2f41   ; que hace: 8?
	jp z,tira_de_lejos_2		;2f43   ; si: desde su propio campo
con_balon_2_1:
	ld a,(08eadh)		;2f46   ; en que esta el juego
	cp 001h		;2f49   ; en que esta el juego: se juega?
	jr z,juega_el_balon_2		;2f4b   ; si: tira, pasa o anda
	cp 003h		;2f4d   ; en que esta el juego: saca de banda el 2?
	jp z,saca_2		;2f4f   ; si: elige a quien, y saca
	cp 005h		;2f52   ; en que esta el juego: saca de fondo el 2?
	jp z,saca_2		;2f54   ; si: elige a quien, y saca
	cp 007h		;2f57   ; en que esta el juego: tiros libres del 2?
	jp z,bota_antes_del_libre_2		;2f59   ; si: hasta que se decide a tirar
juega_el_balon_2:		; Tira, pasa o anda
	ld a,(08c3ch)		;2f5c   ; quien lleva el equipo 2
	call quiere_tirar		;2f5f   ; decide si salta para tirar
	jr nc,juega_el_balon_2_5		;2f62   ; no: adelante, a 0x2FDA: quien lleva el equipo 2
	call bajo_el_aro		;2f64   ; acarreo si esta a menos de 24 puntos de la canasta
	jr nc,juega_el_balon_2_1		;2f67   ; no: adelante, a 0x2F80: acarreo si esta casi debajo y en la misma
	ld (ix+007h),005h		;2f69   ; que hace: 5
	ld a,018h		;2f6d   ; 0x18, para altura del balon
	ld (08e95h),a		;2f6f   ; guarda altura del balon
	ld (ix+013h),000h		;2f72   ; altura, a cero
	ld (ix+00ah),019h		;2f76   ; postura: 0x19
	call altura_del_salto		;2f7a   ; separa al jugador de su sombra
	jp con_balon_2		;2f7d   ; el del equipo 2 que lo lleva
juega_el_balon_2_1:
	call cerca_por_el_fondo		;2f80   ; acarreo si esta casi debajo y en la misma linea
	jr nc,juega_el_balon_2_2		;2f83   ; no: adelante, a 0x2F9C: 0 en el propio, 1 en el del contrario
	ld (ix+007h),005h		;2f85   ; que hace: 5
	ld a,018h		;2f89   ; 0x18, para altura del balon
	ld (08e95h),a		;2f8b   ; guarda altura del balon
	ld (ix+013h),000h		;2f8e   ; altura, a cero
	ld (ix+00ah),023h		;2f92   ; postura: 0x23
	call altura_del_salto		;2f96   ; separa al jugador de su sombra
	jp con_balon_2		;2f99   ; el del equipo 2 que lo lleva
juega_el_balon_2_2:
	call en_que_campo		;2f9c   ; 0 en el propio, 1 en el del contrario
	or a			;2f9f   ; el campo: es cero?
	jr nz,juega_el_balon_2_3		;2fa0   ; no: adelante, a 0x2FAF: que hace: 1
	ld (ix+007h),008h		;2fa2   ; que hace: 8
	ld (ix+013h),000h		;2fa6   ; altura, a cero
	ld (ix+00ah),02dh		;2faa   ; postura: 0x2D
	ret			;2fae   ; fin de juega_el_balon_2
juega_el_balon_2_3:
	ld (ix+007h),001h		;2faf   ; que hace: 1
	ld a,018h		;2fb3   ; 0x18, para altura del balon
	ld (08e95h),a		;2fb5   ; guarda altura del balon
	ld (ix+013h),000h		;2fb8   ; altura, a cero
	ld (ix+008h),000h		;2fbc   ; velocidad en X, a cero
	ld (ix+009h),000h		;2fc0   ; velocidad en Y, a cero
	call postura_de_tiro_2		;2fc4   ; segun desde donde tira el equipo 2
	ld (ix+00ah),a		;2fc7   ; guarda postura
	bit 2,(ix+001h)		;2fca   ; mira a la izquierda?
	jr nz,juega_el_balon_2_4		;2fce   ; si: adelante, a 0x2FD4: separa al jugador de su sombra
	ld (ix+00ah),015h		;2fd0   ; postura: 0x15
juega_el_balon_2_4:
	call altura_del_salto		;2fd4   ; separa al jugador de su sombra
	jp con_balon_2		;2fd7   ; el del equipo 2 que lo lleva
juega_el_balon_2_5:
	ld a,(08c3ch)		;2fda   ; quien lleva el equipo 2
	call quiere_pasar		;2fdd   ; decide si pasa el balon
	jr nc,juega_el_balon_2_9		;2fe0   ; no: adelante, a 0x3059: el campo en que esta
	call bajo_el_aro		;2fe2   ; acarreo si esta a menos de 24 puntos de la canasta
	jr nc,juega_el_balon_2_6		;2fe5   ; no: adelante, a 0x2FFE: acarreo si esta casi debajo y en la misma
	ld (ix+007h),005h		;2fe7   ; que hace: 5
	ld a,018h		;2feb   ; 0x18, para altura del balon
	ld (08e95h),a		;2fed   ; guarda altura del balon
	ld (ix+013h),000h		;2ff0   ; altura, a cero
	ld (ix+00ah),019h		;2ff4   ; postura: 0x19
	call altura_del_salto		;2ff8   ; separa al jugador de su sombra
	jp con_balon_2		;2ffb   ; el del equipo 2 que lo lleva
juega_el_balon_2_6:
	call cerca_por_el_fondo		;2ffe   ; acarreo si esta casi debajo y en la misma linea
	jr nc,juega_el_balon_2_7		;3001   ; no: adelante, a 0x301A: quien lleva el equipo 2
	ld (ix+007h),005h		;3003   ; que hace: 5
	ld a,018h		;3007   ; 0x18, para altura del balon
	ld (08e95h),a		;3009   ; guarda altura del balon
	ld (ix+013h),000h		;300c   ; altura, a cero
	ld (ix+00ah),023h		;3010   ; postura: 0x23
	call altura_del_salto		;3014   ; separa al jugador de su sombra
	jp con_balon_2		;3017   ; el del equipo 2 que lo lleva
juega_el_balon_2_7:
	ld a,(08c3ch)		;301a   ; quien lleva el equipo 2
	call a_quien_pasa		;301d   ; elige a quien, el MSX o el mando
	ld a,(08c3ch)		;3020   ; quien lleva el equipo 2
	call pasaria_atras		;3023   ; acarreo si el MSX iba a pasar a su propio campo
	jr c,juega_el_balon_2_9		;3026   ; si: adelante, a 0x3059: el campo en que esta
	ld hl,00000h		;3028
	ld de,(08f07h)		;302b   ; a quien se la pasa
	ld (08eb5h),de		;302f   ; guarda a quien va el pase
	ld a,(08f06h)		;3033   ; 0xFF si no pasa a nadie
	cp 0ffh		;3036   ; es 0xFF? (0xFF si no pasa a nadie)
	jr nz,juega_el_balon_2_8		;3038   ; no: adelante, a 0x303D: quien lleva el balon
	ld (08eb5h),hl		;303a   ; guarda a quien va el pase
juega_el_balon_2_8:
	ld (08eb3h),hl		;303d   ; guarda quien lleva el balon
	ld a,004h		;3040   ; 4, para donde esta el balon
	ld (08e85h),a		;3042   ; guarda donde esta el balon
	ld hl,08e83h		;3045   ; las marcas del balon
	res 3,(hl)		;3048   ; quita: ya ha empezado
	ld (ix+007h),003h		;304a   ; que hace: 3
	ld (ix+005h),000h		;304e   ; cuenta, a cero
	ld a,(08c3ch)		;3052   ; quien lleva el equipo 2
	call mira_al_companero		;3055   ; el que pasa se vuelve hacia quien recibe
	ret			;3058   ; fin de juega_el_balon_2
juega_el_balon_2_9:
	call apunta_el_campo		;3059   ; el campo en que esta
	call ataca_o_vuelve		;305c   ; en su campo, a su sitio de salida
	call ha_vuelto_atras		;305f   ; acarreo si ha pasado del campo contrario al suyo
	ret nc			;3062   ; sale de juega_el_balon_2 si ha_vuelto_atras vuelve con NC
	ld hl,01287h		;3063   ; CAMPO ATRAS
	call pon_aviso		;3066   ; un cartel
	xor a			;3069   ; A a cero, para donde esta el balon
	ld (08e85h),a		;306a   ; guarda donde esta el balon
	ld (08e95h),a		;306d   ; guarda altura del balon
	call al_borde_de_la_banda		;3070   ; el balon, a la linea de banda
	ld a,002h		;3073   ; 2, para en que esta el juego
	ld (08eadh),a		;3075   ; guarda en que esta el juego
	ld hl,00000h		;3078
	ld (08eb3h),hl		;307b   ; guarda quien lleva el balon
	ld hl,00000h		;307e
	ld (08eb5h),hl		;3081   ; guarda a quien va el pase
	ret			;3084   ; fin de juega_el_balon_2
sube_a_tirar_2:		; Cuatro puntos mas alto cada imagen
	ld a,(ix+013h)		;3085   ; altura
	add a,004h		;3088   ; altura + 4
	ld (ix+013h),a		;308a   ; guarda altura
	call altura_del_salto		;308d   ; separa al jugador de su sombra
	ld a,(ix+013h)		;3090   ; altura
	cp 008h		;3093   ; altura: 8?
	ret c			;3095   ; sale de sube_a_tirar_2 si es menor (altura)
	ld a,(08c3ch)		;3096   ; quien lleva el equipo 2
	call suelta_el_tiro		;3099   ; decide si suelta ya el balon
	jr c,sube_a_tirar_2_1		;309c   ; si: adelante, a 0x30A9: quien lleva el balon
	ld a,(ix+013h)		;309e   ; altura
	cp 010h		;30a1   ; altura: 0x10?
	ret c			;30a3   ; sale de sube_a_tirar_2 si es menor (altura)
	ld (ix+007h),002h		;30a4   ; que hace: 2
	ret			;30a8   ; fin de sube_a_tirar_2
sube_a_tirar_2_1:
	ld hl,00000h		;30a9
	ld (08eb3h),hl		;30ac   ; guarda quien lleva el balon
	ld hl,00000h		;30af
	ld (08eb5h),hl		;30b2   ; guarda a quien va el pase
	ld a,006h		;30b5   ; donde esta el balon: tiro del 2
	ld (08e85h),a		;30b7   ; guarda donde esta el balon
	ld hl,08e83h		;30ba   ; las marcas del balon
	res 3,(hl)		;30bd   ; quita: ya ha empezado
	ld a,(ix+013h)		;30bf   ; altura
	and 0f8h		;30c2   ; altura: solo los bits de 0xF8
	add a,010h		;30c4   ; altura + 0x10
	ld (08e95h),a		;30c6   ; guarda altura del balon
	ld a,(08c3ch)		;30c9   ; quien lleva el equipo 2
	call va_a_entrar		;30cc   ; los puntos que vale el tiro, y si entra
	ld (ix+007h),002h		;30cf   ; que hace: 2
	ld a,(ix+00ah)		;30d3   ; postura
	add a,002h		;30d6   ; postura + 2
	ld (ix+00ah),a		;30d8   ; guarda postura
	bit 2,(ix+001h)		;30db   ; mira a la izquierda?
	jp nz,altura_del_salto		;30df   ; si: separa al jugador de su sombra
	ld (ix+00ah),017h		;30e2   ; postura: 0x17
	jp altura_del_salto		;30e6   ; separa al jugador de su sombra
baja_sin_tirar_2:		; Si cae con el balon, DOBLES
	ld a,(ix+013h)		;30e9   ; altura
	sub 004h		;30ec   ; altura - 4
	ld (ix+013h),a		;30ee   ; guarda altura
	call altura_del_salto		;30f1   ; separa al jugador de su sombra
	ld a,(ix+013h)		;30f4   ; altura
	or a			;30f7   ; altura: es cero?
	ret nz			;30f8   ; sale de baja_sin_tirar_2 si no es cero: altura
	ld (ix+007h),000h		;30f9   ; que hace, a cero
	ld a,(ix+00ah)		;30fd   ; postura
	cp 011h		;3100   ; postura: 0x11?
	jr z,baja_sin_tirar_2_1		;3102   ; si: adelante, a 0x310F: DOBLES
	cp 0a1h		;3104   ; postura: 0xA1?
	jr z,baja_sin_tirar_2_1		;3106   ; si: adelante, a 0x310F: DOBLES
	cp 0d1h		;3108   ; postura: 0xD1?
	jr z,baja_sin_tirar_2_1		;310a   ; si: adelante, a 0x310F: DOBLES
	cp 015h		;310c   ; postura: 0x15?
	ret nz			;310e   ; sale de baja_sin_tirar_2 si no es igual
baja_sin_tirar_2_1:
	ld hl,0128fh		;310f   ; DOBLES
	call pon_aviso		;3112   ; un cartel
	xor a			;3115   ; A a cero, para donde esta el balon
	ld (08e85h),a		;3116   ; guarda donde esta el balon
	ld (08e95h),a		;3119   ; guarda altura del balon
	call al_borde_de_la_banda		;311c   ; el balon, a la linea de banda
pozo_acabado:		; La zona siguiente
	ld a,002h		;311f   ; 2, para en que esta el juego
	ld (08eadh),a		;3121   ; guarda en que esta el juego
	ld hl,00000h		;3124
	ld (08eb3h),hl		;3127   ; guarda quien lleva el balon
	ld hl,00000h		;312a
	ld (08eb5h),hl		;312d   ; guarda a quien va el pase
	ret			;3130   ; fin de pozo_acabado
acaba_de_pasar_2:		; Los brazos por delante, cuatro imagenes
	ld (ix+00ah),020h		;3131   ; postura: 0x20
	bit 2,(ix+001h)		;3135   ; mira a la izquierda?
	jr z,acaba_de_pasar_2_1		;3139   ; no: adelante, a 0x313F: cuenta, uno mas
	ld (ix+00ah),021h		;313b   ; postura: 0x21
acaba_de_pasar_2_1:
	inc (ix+005h)		;313f   ; cuenta, uno mas
	ld a,(ix+005h)		;3142   ; cuenta
	cp 004h		;3145   ; cuenta: 4?
	ret c			;3147   ; sale de acaba_de_pasar_2 si es menor (cuenta)
	ld (ix+007h),000h		;3148   ; que hace, a cero
	ret			;314c   ; fin de acaba_de_pasar_2
acaba_de_sacar_2:		; Y empieza el juego
	ld (ix+00ah),020h		;314d   ; postura: 0x20
	bit 2,(ix+001h)		;3151   ; mira a la izquierda?
	jr z,acaba_de_sacar_2_1		;3155   ; no: adelante, a 0x315B: cuenta, uno mas
	ld (ix+00ah),021h		;3157   ; postura: 0x21
acaba_de_sacar_2_1:
	inc (ix+005h)		;315b   ; cuenta, uno mas
	ld a,(ix+005h)		;315e   ; cuenta
	cp 001h		;3161   ; cuenta: 1?
	ret c			;3163   ; sale de acaba_de_sacar_2 si es menor (cuenta)
	ld (ix+007h),000h		;3164   ; que hace, a cero
	ld a,001h		;3168   ; 1, para en que esta el juego
	ld (08eadh),a		;316a   ; guarda en que esta el juego
	ret			;316d   ; fin de acaba_de_sacar_2
va_al_aro_2:		; Mate o bandeja: hasta la canasta
	ld a,(ix+013h)		;316e   ; altura
	add a,008h		;3171   ; altura + 8
	ld (ix+013h),a		;3173   ; guarda altura
	ld a,(ix+013h)		;3176   ; altura
	cp 018h		;3179   ; altura: 0x18?
	jr c,va_al_aro_2_1		;317b   ; si: adelante, a 0x3181: separa al jugador de su sombra
	ld (ix+013h),018h		;317d   ; altura: 0x18
va_al_aro_2_1:
	call altura_del_salto		;3181   ; separa al jugador de su sombra
	ld de,(08dc2h)		;3184   ; la Y de la canasta de la izquierda
	ld hl,(08dc4h)		;3188   ; la X de la canasta de la izquierda
	ld bc,00000h		;318b   ; 0: para sumarlo
	add hl,bc			;318e   ; la X de la canasta de la izquierda + 0: para sumarlo
	ld (ix+01ah),e		;318f   ; guarda Y a la que va
	ld (ix+01bh),d		;3192   ; guarda Y a la que va, byte alto
	ld (ix+016h),l		;3195   ; guarda X a la que va
	ld (ix+017h),h		;3198   ; guarda X a la que va, byte alto
	xor a			;319b   ; A a cero, para si vale el mando
	ld (08ec1h),a		;319c   ; guarda si vale el mando
	call decide_y_anda		;319f   ; el mando, si lo lleva una persona
	ret nc			;31a2   ; sale de va_al_aro_2 si decide_y_anda vuelve con NC
	ld a,(ix+013h)		;31a3   ; altura
	cp 018h		;31a6   ; altura: 0x18?
	ret c			;31a8   ; sale de va_al_aro_2 si es menor (altura)
	ld a,(ix+00ah)		;31a9   ; postura
	cp 023h		;31ac   ; postura: 0x23?
	jr nz,va_al_aro_2_2		;31ae   ; no: adelante, a 0x31B7: postura:
	ld (ix+00ah),013h		;31b0   ; postura: 0x13
	jp va_al_aro_2_3		;31b4   ; adelante, a 0x31C6: separa al jugador de su sombra
va_al_aro_2_2:
	ld (ix+00ah),01bh		;31b7   ; postura: 0x1B
	call azar		;31bb   ; un numero al azar en A
	bit 0,a		;31be   ; bit 0 de numero al azar?
	jr z,va_al_aro_2_3		;31c0   ; no: adelante, a 0x31C6: separa al jugador de su sombra
	ld (ix+00ah),01dh		;31c2   ; postura: 0x1D
va_al_aro_2_3:
	call altura_del_salto		;31c6   ; separa al jugador de su sombra
	ld (ix+007h),006h		;31c9   ; que hace: 6
	ld hl,00000h		;31cd
	ld (08eb3h),hl		;31d0   ; guarda quien lleva el balon
	ld hl,00000h		;31d3
	ld (08eb5h),hl		;31d6   ; guarda a quien va el pase
	ld a,038h		;31d9   ; 0x38, para altura del balon
	ld (08e95h),a		;31db   ; guarda altura del balon
	call altura_del_balon		;31de   ; lo que se separa el balon de su sombra
	ld de,(08dc2h)		;31e1   ; la Y de la canasta de la izquierda
	ld bc,(08dc4h)		;31e5   ; la X de la canasta de la izquierda
	ld (08e8eh),de		;31e9   ; guarda Y del balon
	ld (08e90h),bc		;31ed   ; guarda X del balon
	ld a,009h		;31f1   ; 9, para donde esta el balon
	ld (08e85h),a		;31f3   ; guarda donde esta el balon
	xor a			;31f6   ; A a cero, para cuenta de la canasta que entra
	ld (08e87h),a		;31f7   ; guarda cuenta de la canasta que entra
	ld a,001h		;31fa   ; 1, para si el tiro entra
	ld (08eaeh),a		;31fc   ; guarda si el tiro entra
	ld a,002h		;31ff   ; 2, para los puntos del tiro
	ld (08eafh),a		;3201   ; guarda los puntos del tiro
	ret			;3204   ; fin de va_al_aro_2
baja_del_aro_2:		; Hasta el suelo
	ld a,(ix+013h)		;3205   ; altura
	sub 004h		;3208   ; altura - 4
	ld (ix+013h),a		;320a   ; guarda altura
	call altura_del_salto		;320d   ; separa al jugador de su sombra
	ld a,(ix+013h)		;3210   ; altura
	or a			;3213   ; altura: es cero?
	ret nz			;3214   ; sale de baja_del_aro_2 si no es cero: altura
	ld (ix+007h),000h		;3215   ; que hace, a cero
	ret			;3219   ; fin de baja_del_aro_2
saca_2:		; Elige a quien, y saca
	ld (ix+00ah),01fh		;321a   ; postura: 0x1F
	ld a,(08eadh)		;321e   ; en que esta el juego
	cp 003h		;3221   ; en que esta el juego: saca de banda el 2?
	jr nz,saca_2_1		;3223   ; no: adelante, a 0x3228: quien lleva el equipo 2
	call pisa_la_banda		;3225   ; arriba o abajo, segun donde este
saca_2_1:
	ld a,(08c3ch)		;3228   ; quien lleva el equipo 2
	call a_quien_saca		;322b   ; lo mismo, en un saque
	ld hl,00000h		;322e
	ld (08eb5h),hl		;3231   ; guarda a quien va el pase
	ld a,(08f06h)		;3234   ; 0xFF si no pasa a nadie
	cp 0ffh		;3237   ; es 0xFF? (0xFF si no pasa a nadie)
	ret z			;3239   ; sale de saca_2 si es igual (0xFF si no pasa a nadie)
	ld de,(08f07h)		;323a   ; a quien se la pasa
	ld (08eb5h),de		;323e   ; guarda a quien va el pase
	ld iy,(08eb5h)		;3242   ; a quien va el pase
	ld (iy+006h),006h		;3246   ; cuenta propia: 6
	ld a,(08eadh)		;324a   ; en que esta el juego
	cp 003h		;324d   ; en que esta el juego: saca de banda el 2?
	jr z,saca_2_2		;324f   ; si: adelante, a 0x325D: acarreo si esta en la mitad de arriba
	ld hl,(08e90h)		;3251   ; X del balon
	ld de,0ffe8h		;3254   ; 24 menos, al sumarlo
	add hl,de			;3257   ; X del balon + 24 menos, al sumarlo
	ld (08e90h),hl		;3258   ; guarda X del balon
	jr saca_2_4		;325b   ; adelante, a 0x326F: quien lleva el balon
saca_2_2:
	ld bc,00018h		;325d
	call mitad_de_arriba		;3260   ; acarreo si esta en la mitad de arriba
	jr c,saca_2_3		;3263   ; si: adelante, a 0x3268: Y del balon
	ld bc,0ffe8h		;3265   ; 24 menos, al sumarlo
saca_2_3:
	ld hl,(08e8eh)		;3268   ; Y del balon
	add hl,bc			;326b   ; Y del balon + 24 menos, al sumarlo
	ld (08e8eh),hl		;326c   ; guarda Y del balon
saca_2_4:
	ld hl,00000h		;326f
	ld (08eb3h),hl		;3272   ; guarda quien lleva el balon
	ld a,004h		;3275   ; 4, para donde esta el balon
	ld (08e85h),a		;3277   ; guarda donde esta el balon
	ld hl,08e83h		;327a   ; las marcas del balon
	res 3,(hl)		;327d   ; quita: ya ha empezado
	ld (ix+007h),004h		;327f   ; que hace: 4
	ld (ix+005h),000h		;3283   ; cuenta, a cero
	ld a,(08c3ch)		;3287   ; quien lleva el equipo 2
	call mira_al_companero		;328a   ; el que pasa se vuelve hacia quien recibe
	ret			;328d   ; fin de saca_2
bota_antes_del_libre_2:		; Hasta que se decide a tirar
	set 2,(ix+001h)		;328e   ; pone la marca: mira a la izquierda
	ld iy,00c65h		;3292   ; bota parado, a la derecha
	call anima_segun_lado		;3296   ; tres bytes mas alla si mira a la izquierda
	ld a,(ix+00ah)		;3299   ; postura
	cp 00ah		;329c   ; postura: 0x0A?
	jr z,bota_antes_del_libre_2_1		;329e   ; si: adelante, a 0x32AE: el bote
	cp 00eh		;32a0   ; postura: 0x0E?
	jr z,bota_antes_del_libre_2_1		;32a2   ; si: adelante, a 0x32AE: el bote
	cp 026h		;32a4   ; postura: 0x26?
	jr z,bota_antes_del_libre_2_1		;32a6   ; si: adelante, a 0x32AE: el bote
	cp 02ah		;32a8   ; postura: 0x2A?
	jr z,bota_antes_del_libre_2_1		;32aa   ; si: adelante, a 0x32AE: el bote
	jr bota_antes_del_libre_2_2		;32ac   ; adelante, a 0x32B6: quien lleva el equipo 2
bota_antes_del_libre_2_1:
	ld a,001h		;32ae   ; en que canal: 1
	ld hl,099e7h		;32b0   ; el bote
	call pon_canal		;32b3   ; la partitura HL en el canal A
bota_antes_del_libre_2_2:
	ld a,(08c3ch)		;32b6   ; quien lleva el equipo 2
	call empieza_el_libre		;32b9   ; decide si empieza el tiro libre
	ret nc			;32bc   ; sale de bota_antes_del_libre_2 si empieza_el_libre vuelve con NC
	ld (ix+007h),007h		;32bd   ; que hace: 7
	ld (ix+005h),000h		;32c1   ; cuenta, a cero
	ld (ix+008h),000h		;32c5   ; velocidad en X, a cero
	ld (ix+009h),000h		;32c9   ; velocidad en Y, a cero
	ret			;32cd   ; fin de bota_antes_del_libre_2
tira_el_libre_2:		; Tres imagenes: solo entra en la segunda
	inc (ix+005h)		;32ce   ; cuenta, uno mas
	ld (ix+00ah),011h		;32d1   ; postura: 0x11
	call altura_del_salto		;32d5   ; separa al jugador de su sombra
	ld a,(ix+005h)		;32d8   ; cuenta
	cp 003h		;32db   ; cuenta: 3?
	jr z,tira_el_libre_2_1		;32dd   ; si: adelante, a 0x32E6: si el tiro entra
	ld a,(08c3ch)		;32df   ; quien lleva el equipo 2
	call suelta_el_libre		;32e2   ; decide si suelta el tiro libre
	ret nc			;32e5   ; sale de tira_el_libre_2 si suelta_el_libre vuelve con NC
tira_el_libre_2_1:
	xor a			;32e6   ; A a cero, para si el tiro entra
	ld (08eaeh),a		;32e7   ; guarda si el tiro entra
	ld a,(ix+005h)		;32ea   ; cuenta
	cp 002h		;32ed   ; cuenta: 2?
	jr nz,tira_el_libre_2_2		;32ef   ; no: adelante, a 0x32F6: los puntos del tiro
	ld a,001h		;32f1   ; 1, para si el tiro entra
	ld (08eaeh),a		;32f3   ; guarda si el tiro entra
tira_el_libre_2_2:
	ld a,001h		;32f6   ; 1, para los puntos del tiro
	ld (08eafh),a		;32f8   ; guarda los puntos del tiro
	ld a,(08eb0h)		;32fb   ; tiros libres que van
	inc a			;32fe   ; tiros libres que van + 1
	ld (08eb0h),a		;32ff   ; guarda tiros libres que van
	ld (ix+00ah),013h		;3302   ; postura: 0x13
	call altura_del_salto		;3306   ; separa al jugador de su sombra
	ld a,006h		;3309   ; 6, para donde esta el balon
	ld (08e85h),a		;330b   ; guarda donde esta el balon
	ld hl,08e83h		;330e   ; las marcas del balon
	res 3,(hl)		;3311   ; quita: ya ha empezado
	ld hl,00000h		;3313
	ld (08eb3h),hl		;3316   ; guarda quien lleva el balon
	ld hl,00000h		;3319
	ld (08eb5h),hl		;331c   ; guarda a quien va el pase
	ld (ix+007h),000h		;331f   ; que hace, a cero
	ret			;3323   ; fin de tira_el_libre_2
tira_de_lejos_2:		; Desde su propio campo
	ld hl,00000h		;3324
	ld (08eb3h),hl		;3327   ; guarda quien lleva el balon
	ld hl,00000h		;332a
	ld (08eb5h),hl		;332d   ; guarda a quien va el pase
	ld a,006h		;3330   ; donde esta el balon: tiro del 2
	ld (08e85h),a		;3332   ; guarda donde esta el balon
	ld hl,08e83h		;3335   ; las marcas del balon
	res 3,(hl)		;3338   ; quita: ya ha empezado
	ld a,(ix+013h)		;333a   ; altura
	and 0f8h		;333d   ; altura: solo los bits de 0xF8
	add a,010h		;333f   ; altura + 0x10
	ld (08e95h),a		;3341   ; guarda altura del balon
	ld a,(08c3ch)		;3344   ; quien lleva el equipo 2
	call va_a_entrar		;3347   ; los puntos que vale el tiro, y si entra
	ld (ix+00ah),02fh		;334a   ; postura: 0x2F
	ld (ix+007h),000h		;334e   ; que hace, a cero
	ret			;3352   ; fin de tira_de_lejos_2
ataca_2:		; El equipo 2, con el balon en manos de otro companero
	ld (ix+003h),003h		;3353   ; estado: 3
	ld a,(08eadh)		;3357   ; en que esta el juego
	cp 001h		;335a   ; en que esta el juego: se juega?
	jr z,ataca_2_1		;335c   ; si: adelante, a 0x336B: en su campo, a su sitio de salida
	cp 003h		;335e   ; en que esta el juego: saca de banda el 2?
	jr z,ataca_2_2		;3360   ; si: adelante, a 0x336F: los de quien saca de banda, segun donde este
	cp 005h		;3362   ; en que esta el juego: saca de fondo el 2?
	jr z,ataca_2_3		;3364   ; si: adelante, a 0x3382: tipo
	cp 007h		;3366   ; en que esta el juego: tiros libres del 2?
	jr z,ataca_2_4		;3368   ; si: adelante, a 0x3395: arriba o abajo, segun donde este
	ret			;336a   ; fin de ataca_2
ataca_2_1:
	call ataca_o_vuelve		;336b   ; en su campo, a su sitio de salida
	ret			;336e   ; fin de ataca_2
ataca_2_2:
	call sitios_del_saque_1		;336f   ; los de quien saca de banda, segun donde este
	ld a,(ix+00bh)		;3372   ; tipo
	sub 005h		;3375   ; tipo - 5
	call cuatro_bytes_de		;3377   ; DE y BC, la entrada A de la tabla DE
	xor a			;337a   ; A a cero, para si vale el mando
	ld (08ec1h),a		;337b   ; guarda si vale el mando
	call va_a		;337e   ; hacia la Y de DE y la X de BC
	ret			;3381   ; fin de ataca_2
ataca_2_3:
	ld a,(ix+00bh)		;3382   ; tipo
	sub 005h		;3385   ; tipo - 5
	ld de,00e8bh		;3387   ; sitios del saque de fondo del 2, quien ataca
	call cuatro_bytes_de		;338a   ; DE y BC, la entrada A de la tabla DE
	xor a			;338d   ; A a cero, para si vale el mando
	ld (08ec1h),a		;338e   ; guarda si vale el mando
	call va_a		;3391   ; hacia la Y de DE y la X de BC
	ret			;3394   ; fin de ataca_2
ataca_2_4:
	call pisa_la_banda		;3395   ; arriba o abajo, segun donde este
	ld (ix+008h),0f8h		;3398   ; velocidad en X: 0xF8
	ld (ix+00ah),005h		;339c   ; postura: 5
	ret			;33a0   ; fin de ataca_2
defiende_2:		; El equipo 2, con el balon en manos del otro equipo
	ld (ix+003h),004h		;33a1   ; estado: 4
	ld a,(ix+007h)		;33a5   ; que hace
	cp 001h		;33a8   ; que hace: 1?
	jp z,vuelve_a_su_campo_2		;33aa   ; si: A su sitio, un rato
	ld a,(08eadh)		;33ad   ; en que esta el juego
	cp 001h		;33b0   ; en que esta el juego: se juega?
	jr z,defiende_jugando_2		;33b2   ; si: robar, marcar o ir a por el
	cp 002h		;33b4   ; en que esta el juego: saca de banda el 1?
	jp z,defiende_la_banda_2		;33b6   ; si: los sitios contra el saque de banda
	cp 004h		;33b9   ; en que esta el juego: saca de fondo el 1?
	jp z,defiende_el_fondo_2		;33bb   ; si: los sitios contra el saque de fondo
	cp 006h		;33be   ; en que esta el juego: tiros libres del 1?
	jp z,espera_el_libre_2		;33c0   ; si: quieto en la banda
	ret			;33c3   ; fin de defiende_2
defiende_jugando_2:		; Robar, marcar o ir a por el
	ld a,(08ec2h)		;33c4   ; cuenta antes de volver a robar
	inc a			;33c7   ; cuenta antes de volver a robar + 1
	ld (08ec2h),a		;33c8   ; guarda cuenta antes de volver a robar
	cp 006h		;33cb   ; cuenta antes de volver a robar: 6?
	jr c,defiende_jugando_2_3		;33cd   ; si: adelante, a 0x3444: quien lleva el equipo 2
	ld a,006h		;33cf   ; tope de la cuenta: 6
	ld (08ec2h),a		;33d1   ; guarda cuenta antes de volver a robar
	ld a,(08c3ch)		;33d4   ; quien lleva el equipo 2
	call intenta_robar		;33d7   ; el MSX, segun la dificultad
	jr nc,defiende_jugando_2_3		;33da   ; no: adelante, a 0x3444: quien lleva el equipo 2
	ld a,(08e95h)		;33dc   ; altura del balon
	cp 011h		;33df   ; altura del balon: 0x11?
	jr nc,defiende_jugando_2_3		;33e1   ; no: adelante, a 0x3444: quien lleva el equipo 2
	call alcanza_el_balon_ajeno		;33e3   ; lo mismo, con mas margen
	jr nc,defiende_jugando_2_3		;33e6   ; no: adelante, a 0x3444: quien lleva el equipo 2
	ld iy,(08eb3h)		;33e8   ; quien lleva el balon
	call estan_de_cara		;33ec   ; acarreo si se miran el uno al otro
	jr nc,defiende_jugando_2_3		;33ef   ; no: adelante, a 0x3444: quien lleva el equipo 2
	call azar		;33f1   ; un numero al azar en A
	cp 019h		;33f4   ; numero al azar: 0x19?
	jr c,defiende_jugando_2_2		;33f6   ; si: adelante, a 0x3422: PERSONAL
	ld (ix+00ah),01eh		;33f8   ; postura: 0x1E
	bit 2,(ix+001h)		;33fc   ; mira a la izquierda?
	jr z,defiende_jugando_2_1		;3400   ; no: adelante, a 0x3406: cuenta antes de volver a robar
	ld (ix+00ah),01fh		;3402   ; postura: 0x1F
defiende_jugando_2_1:
	xor a			;3406   ; A a cero, para cuenta antes de volver a robar
	ld (08ec2h),a		;3407   ; guarda cuenta antes de volver a robar
	ld hl,09a67h		;340a   ; el robo
	call pon_efecto_libre		;340d   ; en el primer canal callado
	ld a,002h		;3410   ; 2, para donde esta el balon
	ld (08e85h),a		;3412   ; guarda donde esta el balon
	push ix		;3415   ; IX pasa a HL
	pop hl			;3417   ; y ya esta en HL
	ld (08eb3h),hl		;3418   ; guarda quien lleva el balon
	ld hl,00000h		;341b
	ld (08eb5h),hl		;341e   ; guarda a quien va el pase
	ret			;3421   ; fin de defiende_jugando_2
defiende_jugando_2_2:
	ld hl,01293h		;3422   ; PERSONAL
	call pon_aviso		;3425   ; un cartel
	xor a			;3428   ; A a cero, para donde esta el balon
	ld (08e85h),a		;3429   ; guarda donde esta el balon
	ld (08e95h),a		;342c   ; guarda altura del balon
	call tiros_libres		;342f   ; el balon, a la linea del tiro libre del otro equipo
	ld hl,00000h		;3432
	ld (08eb3h),hl		;3435   ; guarda quien lleva el balon
	ld hl,00000h		;3438
	ld (08eb5h),hl		;343b   ; guarda a quien va el pase
	ld a,006h		;343e   ; 6, para en que esta el juego
	ld (08eadh),a		;3440   ; guarda en que esta el juego
	ret			;3443   ; fin de defiende_jugando_2
defiende_jugando_2_3:
	ld a,(08c3ch)		;3444   ; quien lleva el equipo 2
	call que_defienda_solo		;3447   ; acarreo si lo lleva el MSX
	jr nc,defiende_jugando_2_5		;344a   ; no: adelante, a 0x345D: Z si
	call lo_lleva_mi_par		;344c   ; Z si el balon lo tiene el que le toca marcar
	jr z,defiende_jugando_2_4		;344f   ; si: adelante, a 0x3459: A 24 puntos por delante
	call marca_a_su_par		;3451   ; se pone entre el y el balon
	ld (ix+007h),001h		;3454   ; que hace: 1
	ret			;3458   ; fin de defiende_jugando_2
defiende_jugando_2_4:
	call se_pega_a_quien_lo_lleva		;3459   ; A 24 puntos por delante
	ret			;345c   ; fin de defiende_jugando_2
defiende_jugando_2_5:
	call soy_el_que_mas_cerca_esta		;345d   ; Z si, de los que defienden, es el mas cercano al balon
	jp nz,marca_a_su_par		;3460   ; no: se pone entre el y el balon
	ld a,0ffh		;3463   ; el mando vale
	ld (08ec1h),a		;3465   ; guarda si vale el mando
	call anda		;3468   ; un paso, y la postura que toca
	ld a,(08c3ch)		;346b   ; quien lleva el equipo 2
	call quiere_robar		;346e   ; el jugador, con el boton recien pulsado
	ret nc			;3471   ; sale de defiende_jugando_2 si quiere_robar vuelve con NC
	ld (ix+00ah),020h		;3472   ; postura: 0x20
	bit 2,(ix+001h)		;3476   ; mira a la izquierda?
	jr z,defiende_jugando_2_6		;347a   ; no: adelante, a 0x3480: altura del balon
	ld (ix+00ah),021h		;347c   ; postura: 0x21
defiende_jugando_2_6:
	ld a,(08e95h)		;3480   ; altura del balon
	cp 011h		;3483   ; altura del balon: 0x11?
	jp nc,salta_a_por_el		;3485   ; no: un salto con los brazos arriba
	call alcanza_el_balon_ajeno		;3488   ; lo mismo, con mas margen
	ret nc			;348b   ; sale de defiende_jugando_2 si alcanza_el_balon_ajeno vuelve con NC
	ld iy,(08eb3h)		;348c   ; quien lleva el balon
	call misma_linea		;3490   ; Z si tienen la misma Y
	ret nz			;3493   ; sale de defiende_jugando_2 si misma_linea vuelve con NZ
	ld iy,(08eb3h)		;3494   ; quien lleva el balon
	call estan_de_cara		;3498   ; acarreo si se miran el uno al otro
	jr c,defiende_jugando_2_7		;349b   ; si: adelante, a 0x34C5: cuenta antes de volver a robar
	call azar		;349d   ; un numero al azar en A
	cp 032h		;34a0   ; numero al azar: 0x32?
	ret nc			;34a2   ; sale de defiende_jugando_2 si es mayor o igual (un numero al azar en A)
	ld hl,01293h		;34a3   ; PERSONAL
	call pon_aviso		;34a6   ; un cartel
	xor a			;34a9   ; A a cero, para donde esta el balon
	ld (08e85h),a		;34aa   ; guarda donde esta el balon
	ld (08e95h),a		;34ad   ; guarda altura del balon
	call tiros_libres		;34b0   ; el balon, a la linea del tiro libre del otro equipo
	ld hl,00000h		;34b3
	ld (08eb3h),hl		;34b6   ; guarda quien lleva el balon
	ld hl,00000h		;34b9
	ld (08eb5h),hl		;34bc   ; guarda a quien va el pase
	ld a,006h		;34bf   ; 6, para en que esta el juego
	ld (08eadh),a		;34c1   ; guarda en que esta el juego
	ret			;34c4   ; fin de defiende_jugando_2
defiende_jugando_2_7:
	xor a			;34c5   ; A a cero, para cuenta antes de volver a robar
	ld (08ec2h),a		;34c6   ; guarda cuenta antes de volver a robar
	ld hl,09a67h		;34c9   ; el robo
	call pon_efecto_libre		;34cc   ; en el primer canal callado
	ld (ix+00ah),01eh		;34cf   ; postura: 0x1E
	bit 2,(ix+001h)		;34d3   ; mira a la izquierda?
	jr z,defiende_jugando_2_8		;34d7   ; no: adelante, a 0x34DD: donde esta el balon
	ld (ix+00ah),01fh		;34d9   ; postura: 0x1F
defiende_jugando_2_8:
	ld a,002h		;34dd   ; 2, para donde esta el balon
	ld (08e85h),a		;34df   ; guarda donde esta el balon
	push ix		;34e2   ; IX pasa a HL
	pop hl			;34e4   ; y ya esta en HL
	ld (08eb3h),hl		;34e5   ; guarda quien lleva el balon
	ld hl,00000h		;34e8
	ld (08eb5h),hl		;34eb   ; guarda a quien va el pase
	ret			;34ee   ; fin de defiende_jugando_2
defiende_la_banda_2:		; Los sitios contra el saque de banda
	call sitios_del_saque_2		;34ef   ; los de quien defiende el saque de banda
	ld a,(ix+00bh)		;34f2   ; tipo
	sub 005h		;34f5   ; tipo - 5
	call cuatro_bytes_de		;34f7   ; DE y BC, la entrada A de la tabla DE
	xor a			;34fa   ; A a cero, para si vale el mando
	ld (08ec1h),a		;34fb   ; guarda si vale el mando
	call va_a		;34fe   ; hacia la Y de DE y la X de BC
	ret			;3501   ; fin de defiende_la_banda_2
defiende_el_fondo_2:		; Los sitios contra el saque de fondo
	ld a,(ix+00bh)		;3502   ; tipo
	sub 005h		;3505   ; tipo - 5
	ld de,00e77h		;3507   ; sitios del saque de fondo del 1, quien defiende
	call cuatro_bytes_de		;350a   ; DE y BC, la entrada A de la tabla DE
	xor a			;350d   ; A a cero, para si vale el mando
	ld (08ec1h),a		;350e   ; guarda si vale el mando
	call va_a		;3511   ; hacia la Y de DE y la X de BC
	ret			;3514   ; fin de defiende_el_fondo_2
espera_el_libre_2:		; Quieto en la banda
	call pisa_la_banda		;3515   ; arriba o abajo, segun donde este
	ld (ix+008h),008h		;3518   ; velocidad en X: 8
	ld (ix+00ah),001h		;351c   ; postura: 1
	ret			;3520   ; fin de espera_el_libre_2
vuelve_a_su_campo_2:		; A su sitio, un rato
	call azar		;3521   ; un numero al azar en A
	cp 028h		;3524   ; numero al azar: 0x28?
	jr nc,vuelve_a_su_campo_2_1		;3526   ; no: adelante, a 0x3532: si vale el mando
	call en_que_campo		;3528   ; 0 en el propio, 1 en el del contrario
	or a			;352b   ; el campo: es cero?
	jr z,vuelve_a_su_campo_2_1		;352c   ; si: adelante, a 0x3532: si vale el mando
	ld (ix+007h),000h		;352e   ; que hace, a cero
vuelve_a_su_campo_2_1:
	xor a			;3532   ; A a cero, para si vale el mando
	ld (08ec1h),a		;3533   ; guarda si vale el mando
	call anda		;3536   ; un paso, y la postura que toca
	ret nc			;3539   ; sale de vuelve_a_su_campo_2 si anda vuelve con NC
	ld (ix+007h),000h		;353a   ; que hace, a cero
	ret			;353e   ; fin de vuelve_a_su_campo_2
t_reloj:		; No se pinta: solo lleva el tiempo
	set 5,(ix+000h)		;353f   ; pone la marca: no se pinta
	ret			;3543   ; fin de t_reloj
reloj_a_punto:		; La presentacion, y el tiempo entero en el marcador
	ld (ix+003h),000h		;3544   ; estado, a cero
	ld a,(ix+005h)		;3548   ; cuenta
	or a			;354b   ; cuenta: es cero?
	jr nz,reloj_a_punto_1		;354c   ; no: adelante, a 0x3556: los minutos de cada parte
	ld a,001h		;354e
	ld hl,09a31h		;3550   ; la red, o el principio
	call pon_efecto_libre		;3553   ; en el primer canal callado
reloj_a_punto_1:
	ld a,(08c3fh)		;3556   ; los minutos de cada parte
	ld (08ebch),a		;3559   ; guarda los minutos
	call pinta_minutos		;355c   ; en el marcador
	xor a			;355f   ; A a cero, para los segundos
	ld (08ebdh),a		;3560   ; guarda los segundos
	call pinta_segundos		;3563   ; en el marcador
	xor a			;3566   ; A a cero, para lo que queda de los treinta segundos
	ld (08ebeh),a		;3567   ; guarda lo que queda de los treinta segundos
	call pinta_treinta_segundos		;356a   ; lo que queda de posesion
	inc (ix+005h)		;356d   ; cuenta, uno mas
	ld a,(ix+005h)		;3570   ; cuenta
	cp 03ch		;3573   ; cuenta: 0x3C?
	ret c			;3575   ; sale de reloj_a_punto si es menor (cuenta)
	ld a,001h		;3576   ; en que canal: 1
	ld hl,09a5dh		;3578   ; el silbato
	call pon_canal		;357b   ; la partitura HL en el canal A
	ld (ix+005h),000h		;357e   ; cuenta, a cero
	ld a,001h		;3582   ; 1, para en que esta el juego
	ld (08eadh),a		;3584   ; guarda en que esta el juego
	ld (ix+003h),001h		;3587   ; estado: 1
	ret			;358b   ; fin de reloj_a_punto
reloj_corre:		; Un segundo cada tres imagenes, y la cuenta de treinta
	ld (ix+003h),001h		;358c   ; estado: 1
	ld a,(08eadh)		;3590   ; en que esta el juego
	cp 001h		;3593   ; en que esta el juego: se juega?
	jr z,reloj_corre_1		;3595   ; si: adelante, a 0x359C: cuenta propia, uno mas
	ld (ix+006h),000h		;3597   ; cuenta propia, a cero
	ret			;359b   ; fin de reloj_corre
reloj_corre_1:
	inc (ix+006h)		;359c   ; cuenta propia, uno mas
	ld a,(ix+006h)		;359f   ; cuenta propia
	cp 003h		;35a2   ; cuenta propia: 3?
	ret c			;35a4   ; sale de reloj_corre si es menor (cuenta propia)
	ld (ix+006h),000h		;35a5   ; cuenta propia, a cero
	ld a,(08ebdh)		;35a9   ; los segundos
	or a			;35ac   ; los segundos: es cero?
	jr nz,un_segundo_menos		;35ad   ; no: Y treinta otra vez, si cambia de equipo
	ld a,(08ebch)		;35af   ; los minutos
	dec a			;35b2   ; los minutos - 1
	ld (08ebch),a		;35b3   ; guarda los minutos
	jp m,acaba_la_parte		;35b6   ; salta: DESCANSO, y cambian de campo
	call pinta_minutos		;35b9   ; en el marcador
	ld a,03ch		;35bc   ; 0x3C, para los segundos
un_segundo_menos:		; Y treinta otra vez, si cambia de equipo
	dec a			;35be   ; los segundos - 1
	ld (08ebdh),a		;35bf   ; guarda los segundos
	call pinta_segundos		;35c2   ; en el marcador
	ld a,(08ebfh)		;35c5   ; donde estaba el balon hace un segundo
	or a			;35c8   ; donde estaba el balon hace un segundo: es cero?
	jr nz,un_segundo_menos_2		;35c9   ; no: adelante, a 0x35DC: donde esta el balon
	ld a,(08e85h)		;35cb   ; donde esta el balon
	ld (08ebfh),a		;35ce   ; guarda donde estaba el balon hace un segundo
	ld a,01eh		;35d1   ; 0x1E, para lo que queda de los treinta segundos
	ld (08ebeh),a		;35d3   ; guarda lo que queda de los treinta segundos
	ret			;35d6   ; fin de un_segundo_menos
un_segundo_menos_1:
	xor a			;35d7   ; A a cero, para donde estaba el balon hace un segundo
	ld (08ebfh),a		;35d8   ; guarda donde estaba el balon hace un segundo
	ret			;35db   ; fin de un_segundo_menos
un_segundo_menos_2:
	ld a,(08e85h)		;35dc   ; donde esta el balon
	cp 001h		;35df   ; donde esta el balon: lo lleva el 1?
	jr c,un_segundo_menos_1		;35e1   ; si: atras, a 0x35D7: donde estaba el balon hace un segundo
	cp 005h		;35e3   ; donde esta el balon: tiro del 1?
	jr nc,un_segundo_menos_1		;35e5   ; no: atras, a 0x35D7: donde estaba el balon hace un segundo
	ld hl,(08ebfh)		;35e7   ; donde estaba el balon hace un segundo
	ld (08ebfh),a		;35ea   ; guarda donde estaba el balon hace un segundo
	bit 0,a		;35ed   ; bit 0 de donde esta el balon?
	jr z,un_segundo_menos_3		;35ef   ; no: adelante, a 0x3603
	ld a,l			;35f1   ; donde estaba el balon hace un segundo, byte bajo, a A
	cp 001h		;35f2   ; donde estaba el balon hace un segundo, byte bajo: 1?
	jr z,cuenta_los_treinta		;35f4   ; si: si llega a cero, 30 SEGUNDOS y saca el otro
	cp 003h		;35f6   ; donde estaba el balon hace un segundo, byte bajo: 3?
	jr z,cuenta_los_treinta		;35f8   ; si: si llega a cero, 30 SEGUNDOS y saca el otro
	ld a,01eh		;35fa   ; 0x1E, para lo que queda de los treinta segundos
	ld (08ebeh),a		;35fc   ; guarda lo que queda de los treinta segundos
	call pinta_treinta_segundos		;35ff   ; lo que queda de posesion
	ret			;3602   ; fin de un_segundo_menos
un_segundo_menos_3:
	ld a,l			;3603   ; donde estaba el balon hace un segundo, byte bajo, a A
	cp 002h		;3604   ; donde estaba el balon hace un segundo, byte bajo: 2?
	jr z,cuenta_los_treinta		;3606   ; si: si llega a cero, 30 SEGUNDOS y saca el otro
	cp 004h		;3608   ; donde estaba el balon hace un segundo, byte bajo: 4?
	jr z,cuenta_los_treinta		;360a   ; si: si llega a cero, 30 SEGUNDOS y saca el otro
	ld a,01eh		;360c   ; 0x1E, para lo que queda de los treinta segundos
	ld (08ebeh),a		;360e   ; guarda lo que queda de los treinta segundos
	call pinta_treinta_segundos		;3611   ; lo que queda de posesion
	ret			;3614   ; fin de un_segundo_menos
cuenta_los_treinta:		; Si llega a cero, 30 SEGUNDOS y saca el otro
	ld a,(08ebeh)		;3615   ; lo que queda de los treinta segundos
	dec a			;3618   ; lo que queda de los treinta segundos - 1
	ld (08ebeh),a		;3619   ; guarda lo que queda de los treinta segundos
	call pinta_treinta_segundos		;361c   ; lo que queda de posesion
	ld a,(08ebeh)		;361f   ; lo que queda de los treinta segundos
	or a			;3622   ; lo que queda de los treinta segundos: es cero?
	ret nz			;3623   ; sale de cuenta_los_treinta si no es cero: lo que queda de los treinta segundos
	ld a,001h		;3624   ; en que canal: 1
	ld hl,09a5dh		;3626   ; el silbato
	call pon_canal		;3629   ; la partitura HL en el canal A
	ld hl,0128bh		;362c   ; 30 SEGUNDOS
	call pon_aviso		;362f   ; un cartel
	ld a,002h		;3632   ; 2, para en que esta el juego
	ld (08eadh),a		;3634   ; guarda en que esta el juego
	ld a,(08ebfh)		;3637   ; donde estaba el balon hace un segundo
	bit 0,a		;363a   ; bit 0 de donde estaba el balon hace un segundo?
	jr z,cuenta_los_treinta_1		;363c   ; no: adelante, a 0x3643: los diez jugadores, con los pies en el suelo
	ld a,003h		;363e   ; 3, para en que esta el juego
	ld (08eadh),a		;3640   ; guarda en que esta el juego
cuenta_los_treinta_1:
	call todos_abajo		;3643   ; los diez jugadores, con los pies en el suelo
	xor a			;3646   ; A a cero, para donde esta el balon
	ld (08e85h),a		;3647   ; guarda donde esta el balon
	ld (08e95h),a		;364a   ; guarda altura del balon
	call al_borde_de_la_banda		;364d   ; el balon, a la linea de banda
	ld hl,00000h		;3650
	ld (08eb3h),hl		;3653   ; guarda quien lleva el balon
	ld hl,00000h		;3656
	ld (08eb5h),hl		;3659   ; guarda a quien va el pase
	ret			;365c   ; fin de cuenta_los_treinta
acaba_la_parte:		; DESCANSO, y cambian de campo
	ld (ix+003h),002h		;365d   ; estado: 2
	ld a,001h		;3661   ; en que canal: 1
	ld hl,09a5dh		;3663   ; el silbato
	call pon_canal		;3666   ; la partitura HL en el canal A
	xor a			;3669   ; A a cero, para en que esta el juego
	ld (08eadh),a		;366a   ; guarda en que esta el juego
	ld (08ec8h),a		;366d   ; guarda si se ha salido, y por donde
	call todos_abajo		;3670   ; los diez jugadores, con los pies en el suelo
	xor a			;3673   ; A a cero, para donde esta el balon
	ld (08e85h),a		;3674   ; guarda donde esta el balon
	ld hl,00000h		;3677
	ld (08eb3h),hl		;367a   ; guarda quien lleva el balon
	ld hl,00000h		;367d
	ld (08eb5h),hl		;3680   ; guarda a quien va el pase
	ld (ix+003h),000h		;3683   ; estado, a cero
	ld (ix+005h),000h		;3687   ; cuenta, a cero
	ld a,(08ebbh)		;368b   ; que parte es
	inc a			;368e   ; que parte es + 1
	ld (08ebbh),a		;368f   ; guarda que parte es
	cp 003h		;3692   ; que parte es: 3?
	jr nc,acaba_el_partido		;3694   ; no: FINAL
	ld hl,01297h		;3696   ; DESCANSO
	call nada_4		;3699   ; un ret
	call ensenia_cartel		;369c   ; el recuadro y el texto de HL
	call nada_4		;369f   ; un ret
	ld bc,007d0h		;36a2   ; cuantas veces: 0x07D0
	call espera_ociosa		;36a5   ; BC veces 250 pasadas de un bucle vacio
	ld c,0fah		;36a8   ; cuantos cuadros: 0xFA
	call espera_o_disparo		;36aa   ; C cincuentavos de segundo, o hasta el disparo
	call colores_de_la_pista		;36ad   ; el fondo, de color
	call pinta_la_parte		;36b0   ; primera o segunda
	ld a,(08c3bh)		;36b3   ; quien lleva el equipo 1
	ld hl,(08c3ch)		;36b6   ; quien lleva el equipo 2
	ld (08c3ch),a		;36b9   ; guarda quien lleva el equipo 2
	ld a,l			;36bc   ; quien lleva el equipo 2, byte bajo, a A
	ld (08c3bh),a		;36bd   ; guarda quien lleva el equipo 1
	ret			;36c0   ; fin de acaba_la_parte
acaba_el_partido:		; FINAL
	ld hl,0129bh		;36c1   ; FINAL
	call pon_aviso		;36c4   ; un cartel
	ld (ix+003h),003h		;36c7   ; estado: 3
	ret			;36cb   ; fin de acaba_el_partido
quien_gana:		; El cartel del que gana, o el del empate
	ld (ix+003h),003h		;36cc   ; estado: 3
	call musica_del_principio		;36d0   ; las tres voces de la musica
	ld a,(08eb9h)		;36d3   ; los puntos del local
	ld bc,(08ebah)		;36d6   ; los puntos del visitante
	cp c			;36da   ; los puntos del local, contra los puntos del visitante, byte bajo
	jr z,quien_gana_1		;36db   ; si: adelante, a 0x36E5: HAN RESULTADO EMPATADOS
	jr c,quien_gana_2		;36dd   ; si: adelante, a 0x36EB: GANA EL EQUIPO VISITANTE
	ld hl,0129fh		;36df   ; GANA EL EQUIPO LOCAL
	jp quien_gana_3		;36e2   ; adelante, a 0x36EE: un ret
quien_gana_1:
	ld hl,012a7h		;36e5   ; HAN RESULTADO EMPATADOS
	jp quien_gana_3		;36e8   ; adelante, a 0x36EE: un ret
quien_gana_2:
	ld hl,012a3h		;36eb   ; GANA EL EQUIPO VISITANTE
quien_gana_3:
	call nada_4		;36ee   ; un ret
	call ensenia_cartel		;36f1   ; el recuadro y el texto de HL
	call nada_4		;36f4   ; un ret
	ld bc,007d0h		;36f7   ; cuantas veces: 0x07D0
	call espera_ociosa		;36fa   ; BC veces 250 pasadas de un bucle vacio
	ld c,0fah		;36fd   ; cuantos cuadros: 0xFA
	call espera_o_disparo		;36ff   ; C cincuentavos de segundo, o hasta el disparo
	jp vuelve_al_menu		;3702   ; en la segunda parte, los mandos vuelven a su equipo
espera_ociosa:		; BC veces 250 pasadas de un bucle vacio
	push af			;3705   ; guarda A y banderas: el bucle lo gasta
espera_ociosa_1:
	push bc			;3706   ; guarda BC: el bucle lo gasta
	ld b,0fah		;3707   ; 250 vueltas
espera_ociosa_2:
	djnz espera_ociosa_2		;3709   ; repite desde 0x3709, 250 vueltas
	pop bc			;370b   ; BC otra vez, como en 0x3706
	dec bc			;370c   ; BC, al byte de antes
	ld a,c			;370d
	or b			;370e
	jr nz,espera_ociosa_1		;370f   ; no: atras, a 0x3706: 250 vueltas
	pop af			;3711   ; A y banderas otra vez, como en 0x3705
	ret			;3712   ; fin de espera_ociosa
t_marca:		; La marca sobre la cabeza de quien lleva cada persona
	set 5,(ix+000h)		;3713   ; pone la marca: no se pinta
	ret			;3717   ; fin de t_marca
marca_del_1:		; Sobre el que lleva el jugador 1
	ld hl,(08ec4h)		;3718   ; el que lleva el jugador 1
	jp pon_la_marca		;371b   ; donde esten sus pies
marca_del_2:		; Sobre el que lleva el jugador 2
	ld hl,(08ec6h)		;371e   ; el que lleva el jugador 2
	jp pon_la_marca		;3721   ; donde esten sus pies
pon_la_marca:		; Donde esten sus pies; si salta, no se ve
	ld a,l			;3724   ; el que lleva el jugador 1, byte bajo, a A
	or h			;3725   ; el que lleva el jugador 1, byte bajo, junto con el que lleva el jugador 1, byte alto
	ret z			;3726   ; sale de pon_la_marca si es cero
	push hl			;3727   ; HL pasa a IY
	pop iy		;3728   ; y ya esta en IY
	ld a,(iy+013h)		;372a   ; altura
	or a			;372d   ; altura: es cero?
	ret nz			;372e   ; sale de pon_la_marca si no es cero: altura
	res 5,(ix+000h)		;372f   ; quita la marca: no se pinta
	ld l,(iy+00eh)		;3733   ; X
	ld h,(iy+00fh)		;3736   ; X, byte alto
	ld (ix+00eh),l		;3739   ; guarda X
	ld (ix+00fh),h		;373c   ; guarda X, byte alto
	ld l,(iy+00ch)		;373f   ; Y
	ld h,(iy+00dh)		;3742   ; Y, byte alto
	ld (ix+00ch),l		;3745   ; guarda Y
	ld (ix+00dh),h		;3748   ; guarda Y, byte alto
	ret			;374b   ; fin de pon_la_marca

; ----------------------------------------------------------------------
; DATOS figura_374C: Una figura de 2 piezas
;   0x374c..0x374f  (3 bytes)
DATA_figura_374C:
	defb 082h,04fh,037h	; 374c

; ----------------------------------------------------------------------
; DATOS piezas_374F: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x374f..0x3759  (10 bytes)
DATA_piezas_374F:
	defb 000h,000h,000h,050h,03ch,0f8h,000h,000h,02ch,03ch	; 374f  ...P<...,<

; ----------------------------------------------------------------------
; DATOS figura_3759: Una figura de 1 piezas
;   0x3759..0x375c  (3 bytes)
DATA_figura_3759:
	defb 081h,05ch,037h	; 3759

; ----------------------------------------------------------------------
; DATOS piezas_375C: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x375c..0x3761  (5 bytes)
DATA_piezas_375C:
	defb 0c8h,0f8h,000h,039h,039h	; 375c

; ----------------------------------------------------------------------
; DATOS figura_3761: Una figura de 1 piezas
;   0x3761..0x3764  (3 bytes)
DATA_figura_3761:
	defb 081h,064h,037h	; 3761

; ----------------------------------------------------------------------
; DATOS piezas_3764: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3764..0x3769  (5 bytes)
DATA_piezas_3764:
	defb 0c8h,0f8h,000h,07bh,039h	; 3764

; ----------------------------------------------------------------------
; DATOS figura_3769: Una figura de 1 piezas
;   0x3769..0x376c  (3 bytes)
DATA_figura_3769:
	defb 081h,06ch,037h	; 3769

; ----------------------------------------------------------------------
; DATOS piezas_376C: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x376c..0x3771  (5 bytes)
DATA_piezas_376C:
	defb 0c8h,0f8h,000h,039h,039h	; 376c

; ----------------------------------------------------------------------
; DATOS figura_3771: Una figura de 1 piezas
;   0x3771..0x3774  (3 bytes)
DATA_figura_3771:
	defb 081h,074h,037h	; 3771

; ----------------------------------------------------------------------
; DATOS piezas_3774: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3774..0x3779  (5 bytes)
DATA_piezas_3774:
	defb 0c8h,0f8h,000h,0bdh,039h	; 3774

; ----------------------------------------------------------------------
; DATOS figura_3779: Una figura de 1 piezas
;   0x3779..0x377c  (3 bytes)
DATA_figura_3779:
	defb 081h,07ch,037h	; 3779

; ----------------------------------------------------------------------
; DATOS piezas_377C: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x377c..0x3781  (5 bytes)
DATA_piezas_377C:
	defb 0d8h,000h,000h,0ffh,039h	; 377c

; ----------------------------------------------------------------------
; DATOS figura_3781: Una figura de 2 piezas
;   0x3781..0x3784  (3 bytes)
DATA_figura_3781:
	defb 082h,084h,037h	; 3781

; ----------------------------------------------------------------------
; DATOS piezas_3784: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3784..0x378e  (10 bytes)
DATA_piezas_3784:
	defb 0eeh,000h,000h,06ch,03ch,0e0h,000h,000h,0b6h,03dh	; 3784  ...l<....=

; ----------------------------------------------------------------------
; DATOS figura_378E: Una figura de 2 piezas
;   0x378e..0x3791  (3 bytes)
DATA_figura_378E:
	defb 082h,091h,037h	; 378e

; ----------------------------------------------------------------------
; DATOS piezas_3791: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3791..0x379b  (10 bytes)
DATA_piezas_3791:
	defb 0eeh,000h,000h,0dah,03ch,0e0h,000h,008h,02ah,03eh	; 3791  ....<...*>

; ----------------------------------------------------------------------
; DATOS figura_379B: Una figura de 2 piezas
;   0x379b..0x379e  (3 bytes)
DATA_figura_379B:
	defb 082h,09eh,037h	; 379b

; ----------------------------------------------------------------------
; DATOS piezas_379E: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x379e..0x37a8  (10 bytes)
DATA_piezas_379E:
	defb 0e0h,000h,000h,07ch,03eh,0eeh,000h,000h,048h,03dh	; 379e  ...|>...H=

; ----------------------------------------------------------------------
; DATOS figura_37A8: Una figura de 3 piezas
;   0x37a8..0x37ab  (3 bytes)
DATA_figura_37A8:
	defb 083h,0abh,037h	; 37a8

; ----------------------------------------------------------------------
; DATOS piezas_37AB: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x37ab..0x37ba  (15 bytes)
DATA_piezas_37AB:
	defb 0e0h,000h,000h,0f0h,03eh,0eeh,000h,000h,06ch,03ch,0eeh,010h,000h,02ch,03ch	; 37ab  ....>...l<...,<

; ----------------------------------------------------------------------
; DATOS figura_37BA: Una figura de 3 piezas
;   0x37ba..0x37bd  (3 bytes)
DATA_figura_37BA:
	defb 083h,0bdh,037h	; 37ba

; ----------------------------------------------------------------------
; DATOS piezas_37BD: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x37bd..0x37cc  (15 bytes)
DATA_piezas_37BD:
	defb 0eeh,000h,000h,0dah,03ch,0e0h,000h,000h,064h,03fh,0f3h,010h,000h,02ch,03ch	; 37bd  ....<...d?...,<

; ----------------------------------------------------------------------
; DATOS figura_37CC: Una figura de 3 piezas
;   0x37cc..0x37cf  (3 bytes)
DATA_figura_37CC:
	defb 083h,0cfh,037h	; 37cc

; ----------------------------------------------------------------------
; DATOS piezas_37CF: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x37cf..0x37de  (15 bytes)
DATA_piezas_37CF:
	defb 0e0h,000h,000h,0d8h,03fh,0f8h,010h,000h,03eh,03ch,0eeh,000h,000h,048h,03dh	; 37cf  ....?...><...H=

; ----------------------------------------------------------------------
; DATOS figura_37DE: Una figura de 2 piezas
;   0x37de..0x37e1  (3 bytes)
DATA_figura_37DE:
	defb 082h,0e1h,037h	; 37de

; ----------------------------------------------------------------------
; DATOS piezas_37E1: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x37e1..0x37eb  (10 bytes)
DATA_piezas_37E1:
	defb 000h,000h,000h,058h,03ch,0e0h,000h,000h,0f2h,042h	; 37e1  ...X<....B

; ----------------------------------------------------------------------
; DATOS figura_37EB: Una figura de 2 piezas
;   0x37eb..0x37ee  (3 bytes)
DATA_figura_37EB:
	defb 082h,0eeh,037h	; 37eb

; ----------------------------------------------------------------------
; DATOS piezas_37EE: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x37ee..0x37f8  (10 bytes)
DATA_piezas_37EE:
	defb 000h,000h,000h,058h,03ch,0e0h,000h,000h,0b4h,043h	; 37ee  ...X<....C

; ----------------------------------------------------------------------
; DATOS figura_37F8: Una figura de 2 piezas
;   0x37f8..0x37fb  (3 bytes)
DATA_figura_37F8:
	defb 082h,0fbh,037h	; 37f8

; ----------------------------------------------------------------------
; DATOS piezas_37FB: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x37fb..0x3805  (10 bytes)
DATA_piezas_37FB:
	defb 000h,000h,000h,058h,03ch,0e0h,000h,000h,076h,044h	; 37fb  ...X<...vD

; ----------------------------------------------------------------------
; DATOS figura_3805: Una figura de 2 piezas
;   0x3805..0x3808  (3 bytes)
DATA_figura_3805:
	defb 082h,008h,038h	; 3805

; ----------------------------------------------------------------------
; DATOS piezas_3808: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3808..0x3812  (10 bytes)
DATA_piezas_3808:
	defb 000h,000h,000h,058h,03ch,0e0h,000h,000h,038h,045h	; 3808  ...X<...8E

; ----------------------------------------------------------------------
; DATOS figura_3812: Una figura de 2 piezas
;   0x3812..0x3815  (3 bytes)
DATA_figura_3812:
	defb 082h,015h,038h	; 3812

; ----------------------------------------------------------------------
; DATOS piezas_3815: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3815..0x381f  (10 bytes)
DATA_piezas_3815:
	defb 000h,000h,000h,058h,03ch,0e0h,000h,000h,01eh,046h	; 3815  ...X<....F

; ----------------------------------------------------------------------
; DATOS figura_381F: Una figura de 2 piezas
;   0x381f..0x3822  (3 bytes)
DATA_figura_381F:
	defb 082h,022h,038h	; 381f

; ----------------------------------------------------------------------
; DATOS piezas_3822: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3822..0x382c  (10 bytes)
DATA_piezas_3822:
	defb 000h,000h,000h,058h,03ch,0e0h,000h,000h,0dah,046h	; 3822  ...X<....F

; ----------------------------------------------------------------------
; DATOS figura_382C: Una figura de 2 piezas
;   0x382c..0x382f  (3 bytes)
DATA_figura_382C:
	defb 082h,02fh,038h	; 382c

; ----------------------------------------------------------------------
; DATOS piezas_382F: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x382f..0x3839  (10 bytes)
DATA_piezas_382F:
	defb 000h,000h,000h,058h,03ch,0e0h,000h,000h,090h,047h	; 382f  ...X<....G

; ----------------------------------------------------------------------
; DATOS figura_3839: Una figura de 2 piezas
;   0x3839..0x383c  (3 bytes)
DATA_figura_3839:
	defb 082h,03ch,038h	; 3839

; ----------------------------------------------------------------------
; DATOS piezas_383C: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x383c..0x3846  (10 bytes)
DATA_piezas_383C:
	defb 0eeh,000h,000h,0dah,03ch,0e0h,000h,000h,052h,040h	; 383c  ....<...R@

; ----------------------------------------------------------------------
; DATOS figura_3846: Una figura de 2 piezas
;   0x3846..0x3849  (3 bytes)
DATA_figura_3846:
	defb 082h,049h,038h	; 3846

; ----------------------------------------------------------------------
; DATOS piezas_3849: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3849..0x3853  (10 bytes)
DATA_piezas_3849:
	defb 0eeh,000h,000h,0dah,03ch,0e0h,000h,000h,0c6h,040h	; 3849  ....<....@

; ----------------------------------------------------------------------
; DATOS figura_3853: Una figura de 2 piezas
;   0x3853..0x3856  (3 bytes)
DATA_figura_3853:
	defb 082h,056h,038h	; 3853

; ----------------------------------------------------------------------
; DATOS piezas_3856: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3856..0x3860  (10 bytes)
DATA_piezas_3856:
	defb 000h,000h,000h,058h,03ch,0e0h,000h,000h,052h,048h	; 3856  ...X<...RH

; ----------------------------------------------------------------------
; DATOS figura_3860: Una figura de 3 piezas
;   0x3860..0x3863  (3 bytes)
DATA_figura_3860:
	defb 083h,063h,038h	; 3860

; ----------------------------------------------------------------------
; DATOS piezas_3863: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3863..0x3872  (15 bytes)
DATA_piezas_3863:
	defb 0eeh,010h,000h,02ch,03ch,0eeh,000h,000h,0dah,03ch,0e0h,000h,000h,028h,041h	; 3863  ...,<....<...(A

; ----------------------------------------------------------------------
; DATOS figura_3872: Una figura de 3 piezas
;   0x3872..0x3875  (3 bytes)
DATA_figura_3872:
	defb 083h,075h,038h	; 3872

; ----------------------------------------------------------------------
; DATOS piezas_3875: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3875..0x3884  (15 bytes)
DATA_piezas_3875:
	defb 0eeh,000h,000h,0dah,03ch,0e0h,000h,000h,09ch,041h,0f8h,010h,000h,03eh,03ch	; 3875  ....<....A...><

; ----------------------------------------------------------------------
; DATOS figura_3884: Una figura de 2 piezas
;   0x3884..0x3887  (3 bytes)
DATA_figura_3884:
	defb 082h,087h,038h	; 3884

; ----------------------------------------------------------------------
; DATOS piezas_3887: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3887..0x3891  (10 bytes)
DATA_piezas_3887:
	defb 0eeh,000h,000h,06ch,03ch,0e0h,0fch,004h,016h,042h	; 3887  ...l<....B

; ----------------------------------------------------------------------
; DATOS figura_3891: Una figura de 2 piezas
;   0x3891..0x3894  (3 bytes)
DATA_figura_3891:
	defb 082h,094h,038h	; 3891

; ----------------------------------------------------------------------
; DATOS piezas_3894: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3894..0x389e  (10 bytes)
DATA_piezas_3894:
	defb 0e0h,000h,000h,07eh,042h,0eeh,000h,000h,0dah,03ch	; 3894  ...~B....<

; ----------------------------------------------------------------------
; DATOS figura_389E: Una figura de 2 piezas
;   0x389e..0x38a1  (3 bytes)
DATA_figura_389E:
	defb 082h,0a1h,038h	; 389e

; ----------------------------------------------------------------------
; DATOS piezas_38A1: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x38a1..0x38ab  (10 bytes)
DATA_piezas_38A1:
	defb 0eeh,000h,000h,00eh,049h,0e0h,000h,000h,058h,04ah	; 38a1  ....I...XJ

; ----------------------------------------------------------------------
; DATOS figura_38AB: Una figura de 2 piezas
;   0x38ab..0x38ae  (3 bytes)
DATA_figura_38AB:
	defb 082h,0aeh,038h	; 38ab

; ----------------------------------------------------------------------
; DATOS piezas_38AE: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x38ae..0x38b8  (10 bytes)
DATA_piezas_38AE:
	defb 0eeh,000h,000h,07ch,049h,0e0h,000h,000h,0cch,04ah	; 38ae  ...|I....J

; ----------------------------------------------------------------------
; DATOS figura_38B8: Una figura de 2 piezas
;   0x38b8..0x38bb  (3 bytes)
DATA_figura_38B8:
	defb 082h,0bbh,038h	; 38b8

; ----------------------------------------------------------------------
; DATOS piezas_38BB: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x38bb..0x38c5  (10 bytes)
DATA_piezas_38BB:
	defb 0eeh,000h,000h,0eah,049h,0e0h,000h,000h,040h,04bh	; 38bb  ....I...@K

; ----------------------------------------------------------------------
; DATOS figura_38C5: Una figura de 3 piezas
;   0x38c5..0x38c8  (3 bytes)
DATA_figura_38C5:
	defb 083h,0c8h,038h	; 38c5

; ----------------------------------------------------------------------
; DATOS piezas_38C8: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x38c8..0x38d7  (15 bytes)
DATA_piezas_38C8:
	defb 0e0h,000h,000h,0a2h,04bh,0eeh,000h,000h,00eh,049h,0eeh,010h,000h,02ch,03ch	; 38c8  ....K....I...,<

; ----------------------------------------------------------------------
; DATOS figura_38D7: Una figura de 3 piezas
;   0x38d7..0x38da  (3 bytes)
DATA_figura_38D7:
	defb 083h,0dah,038h	; 38d7

; ----------------------------------------------------------------------
; DATOS piezas_38DA: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x38da..0x38e9  (15 bytes)
DATA_piezas_38DA:
	defb 0eeh,000h,000h,07ch,049h,0e0h,000h,000h,016h,04ch,0f3h,010h,000h,02ch,03ch	; 38da  ...|I....L...,<

; ----------------------------------------------------------------------
; DATOS figura_38E9: Una figura de 3 piezas
;   0x38e9..0x38ec  (3 bytes)
DATA_figura_38E9:
	defb 083h,0ech,038h	; 38e9

; ----------------------------------------------------------------------
; DATOS piezas_38EC: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x38ec..0x38fb  (15 bytes)
DATA_piezas_38EC:
	defb 0f8h,010h,000h,03eh,03ch,0eeh,000h,000h,0eah,049h,0e0h,000h,000h,08ah,04ch	; 38ec  ...><....I....L

; ----------------------------------------------------------------------
; DATOS figura_38FB: Una figura de 2 piezas
;   0x38fb..0x38fe  (3 bytes)
DATA_figura_38FB:
	defb 082h,0feh,038h	; 38fb

; ----------------------------------------------------------------------
; DATOS piezas_38FE: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x38fe..0x3908  (10 bytes)
DATA_piezas_38FE:
	defb 0eeh,000h,000h,07ch,049h,0e0h,000h,000h,004h,04dh	; 38fe  ...|I....M

; ----------------------------------------------------------------------
; DATOS figura_3908: Una figura de 2 piezas
;   0x3908..0x390b  (3 bytes)
DATA_figura_3908:
	defb 082h,00bh,039h	; 3908

; ----------------------------------------------------------------------
; DATOS piezas_390B: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x390b..0x3915  (10 bytes)
DATA_piezas_390B:
	defb 0eeh,000h,000h,07ch,049h,0e0h,000h,000h,06ch,04dh	; 390b  ...|I...lM

; ----------------------------------------------------------------------
; DATOS figura_3915: Una figura de 3 piezas
;   0x3915..0x3918  (3 bytes)
DATA_figura_3915:
	defb 083h,018h,039h	; 3915

; ----------------------------------------------------------------------
; DATOS piezas_3918: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3918..0x3927  (15 bytes)
DATA_piezas_3918:
	defb 0eeh,010h,000h,02ch,03ch,0eeh,000h,000h,07ch,049h,0e0h,000h,000h,0d4h,04dh	; 3918  ...,<...|I....M

; ----------------------------------------------------------------------
; DATOS figura_3927: Una figura de 3 piezas
;   0x3927..0x392a  (3 bytes)
DATA_figura_3927:
	defb 083h,02ah,039h	; 3927

; ----------------------------------------------------------------------
; DATOS piezas_392A: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x392a..0x3939  (15 bytes)
DATA_piezas_392A:
	defb 0eeh,000h,000h,07ch,049h,0e0h,000h,000h,048h,04eh,0f8h,010h,000h,03eh,03ch	; 392a  ...|I...HN...><

; ----------------------------------------------------------------------
; DATOS dibujo_3939: Un dibujo de 16 por 16 puntos, con su mascara
;   0x3939..0x397b  (66 bytes)
DATA_dibujo_3939:
	defb 004h,010h,00eh,003h,00fh,000h,0e1h,03ch,0f0h,00ch,03ch,0c3h,00fh,0c2h,078h,02ch	; 3939  .......<..<...x,
	defb 040h,02dh,0d2h,038h,020h,025h,01eh,00ch,081h,02dh,001h,0c3h,00fh,0c2h,000h,03ch	; 3949  @-.8 %...-.....<
	defb 0f0h,02ch,000h,043h,00fh,040h,000h,050h,020h,0c0h,000h,040h,090h,040h,000h,050h	; 3959  .,.C.@.P ..@.@.P
	defb 040h,0c0h,000h,0a0h,050h,040h,000h,010h,0a0h,020h,000h,010h,020h,000h,000h,000h	; 3969  @...P@... .. ...
	defb 000h,000h	; 3979

; ----------------------------------------------------------------------
; DATOS dibujo_397B: Un dibujo de 16 por 16 puntos, con su mascara
;   0x397b..0x39bd  (66 bytes)
DATA_dibujo_397B:
	defb 004h,010h,00eh,000h,000h,000h,0e1h,007h,00fh,000h,01eh,069h,01eh,00ch,03ch,096h	; 397b  ...........i..<.
	defb 0e1h,0c2h,0f0h,02dh,0f0h,069h,01eh,01eh,0f0h,02dh,012h,02dh,0f0h,069h,001h,0c3h	; 398b  ...-.i...-.-.i..
	defb 00fh,0c2h,000h,03ch,0f0h,00ch,000h,007h,00fh,040h,000h,080h,0a0h,0c0h,000h,0a0h	; 399b  ...<.....@......
	defb 090h,020h,010h,010h,000h,0a0h,000h,050h,050h,010h,000h,080h,080h,080h,000h,000h	; 39ab  . .....PP.......
	defb 080h,000h	; 39bb

; ----------------------------------------------------------------------
; DATOS dibujo_39BD: Un dibujo de 16 por 16 puntos, con su mascara
;   0x39bd..0x39ff  (66 bytes)
DATA_dibujo_39BD:
	defb 004h,010h,00eh,040h,0a0h,040h,0e1h,025h,04bh,050h,01eh,078h,0f0h,094h,00fh,0c3h	; 39bd  ...@.@.%KP.x....
	defb 01eh,0a4h,0f0h,00ch,041h,0c3h,01eh,028h,080h,069h,001h,084h,040h,069h,001h,0c3h	; 39cd  ....A..(.i..@i..
	defb 00fh,0c2h,010h,078h,0f0h,02ch,000h,007h,087h,048h,000h,061h,078h,028h,000h,081h	; 39dd  ...x.,...H.ax(..
	defb 0b4h,084h,000h,001h,078h,084h,000h,001h,0b4h,084h,000h,000h,078h,008h,000h,000h	; 39ed  ....x.......x...
	defb 007h,000h	; 39fd

; ----------------------------------------------------------------------
; DATOS dibujo_39FF: Un dibujo de 24 por 8 puntos, con su mascara
;   0x39ff..0x3a31  (50 bytes)
DATA_dibujo_39FF:
	defb 006h,008h,003h,008h,000h,000h,001h,00ch,016h,00ch,000h,000h,003h,086h,03ch,086h	; 39ff  ..............<.
	defb 000h,000h,016h,0c3h,069h,0c3h,000h,000h,03ch,069h,03ch,069h,000h,000h,069h,0c3h	; 3a0f  ....i...<i<i..i.
	defb 016h,0e1h,000h,000h,078h,086h,003h,0e1h,000h,000h,078h,00ch,001h,00fh,000h,000h	; 3a1f  ....x.....x.....
	defb 00fh,008h	; 3a2f

; ----------------------------------------------------------------------
; DATOS figura_3A31: Una figura de 2 piezas
;   0x3a31..0x3a34  (3 bytes)
DATA_figura_3A31:
	defb 082h,034h,03ah	; 3a31

; ----------------------------------------------------------------------
; DATOS piezas_3A34: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3a34..0x3a3e  (10 bytes)
DATA_piezas_3A34:
	defb 0eeh,000h,000h,0c2h,04eh,0e0h,000h,000h,00ch,050h	; 3a34  ....N....P

; ----------------------------------------------------------------------
; DATOS figura_3A3E: Una figura de 2 piezas
;   0x3a3e..0x3a41  (3 bytes)
DATA_figura_3A3E:
	defb 082h,041h,03ah	; 3a3e

; ----------------------------------------------------------------------
; DATOS piezas_3A41: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3a41..0x3a4b  (10 bytes)
DATA_piezas_3A41:
	defb 0eeh,000h,000h,030h,04fh,0e0h,000h,000h,080h,050h	; 3a41  ...0O....P

; ----------------------------------------------------------------------
; DATOS figura_3A4B: Una figura de 2 piezas
;   0x3a4b..0x3a4e  (3 bytes)
DATA_figura_3A4B:
	defb 082h,04eh,03ah	; 3a4b

; ----------------------------------------------------------------------
; DATOS piezas_3A4E: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3a4e..0x3a58  (10 bytes)
DATA_piezas_3A4E:
	defb 0eeh,000h,000h,09eh,04fh,0e0h,000h,000h,0fah,050h	; 3a4e  ....O....P

; ----------------------------------------------------------------------
; DATOS figura_3A58: Una figura de 3 piezas
;   0x3a58..0x3a5b  (3 bytes)
DATA_figura_3A58:
	defb 083h,05bh,03ah	; 3a58

; ----------------------------------------------------------------------
; DATOS piezas_3A5B: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3a5b..0x3a6a  (15 bytes)
DATA_piezas_3A5B:
	defb 0ech,010h,000h,02ch,03ch,0eeh,000h,000h,0c2h,04eh,0e0h,000h,000h,06eh,051h	; 3a5b  ...,<....N...nQ

; ----------------------------------------------------------------------
; DATOS figura_3A6A: Una figura de 3 piezas
;   0x3a6a..0x3a6d  (3 bytes)
DATA_figura_3A6A:
	defb 083h,06dh,03ah	; 3a6a

; ----------------------------------------------------------------------
; DATOS piezas_3A6D: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3a6d..0x3a7c  (15 bytes)
DATA_piezas_3A6D:
	defb 0f0h,010h,000h,02ch,03ch,0eeh,000h,000h,030h,04fh,0e0h,000h,000h,0e2h,051h	; 3a6d  ...,<...0O....Q

; ----------------------------------------------------------------------
; DATOS figura_3A7C: Una figura de 3 piezas
;   0x3a7c..0x3a7f  (3 bytes)
DATA_figura_3A7C:
	defb 083h,07fh,03ah	; 3a7c

; ----------------------------------------------------------------------
; DATOS piezas_3A7F: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3a7f..0x3a8e  (15 bytes)
DATA_piezas_3A7F:
	defb 0f6h,010h,000h,03eh,03ch,0e0h,000h,000h,05ch,052h,0eeh,000h,000h,09eh,04fh	; 3a7f  ...><...\R....O

; ----------------------------------------------------------------------
; DATOS figura_3A8E: Una figura de 2 piezas
;   0x3a8e..0x3a91  (3 bytes)
DATA_figura_3A8E:
	defb 082h,091h,03ah	; 3a8e

; ----------------------------------------------------------------------
; DATOS piezas_3A91: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3a91..0x3a9b  (10 bytes)
DATA_piezas_3A91:
	defb 0eeh,000h,000h,030h,04fh,0e0h,000h,000h,0d0h,052h	; 3a91  ...0O....R

; ----------------------------------------------------------------------
; DATOS figura_3A9B: Una figura de 2 piezas
;   0x3a9b..0x3a9e  (3 bytes)
DATA_figura_3A9B:
	defb 082h,09eh,03ah	; 3a9b

; ----------------------------------------------------------------------
; DATOS piezas_3A9E: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3a9e..0x3aa8  (10 bytes)
DATA_piezas_3A9E:
	defb 0eeh,000h,000h,030h,04fh,0e0h,000h,000h,032h,053h	; 3a9e  ...0O...2S

; ----------------------------------------------------------------------
; DATOS figura_3AA8: Una figura de 3 piezas
;   0x3aa8..0x3aab  (3 bytes)
DATA_figura_3AA8:
	defb 083h,0abh,03ah	; 3aa8

; ----------------------------------------------------------------------
; DATOS piezas_3AAB: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3aab..0x3aba  (15 bytes)
DATA_piezas_3AAB:
	defb 0eeh,000h,000h,030h,04fh,0edh,010h,000h,02ch,03ch,0e0h,000h,000h,08eh,053h	; 3aab  ...0O...,<....S

; ----------------------------------------------------------------------
; DATOS figura_3ABA: Una figura de 3 piezas
;   0x3aba..0x3abd  (3 bytes)
DATA_figura_3ABA:
	defb 083h,0bdh,03ah	; 3aba

; ----------------------------------------------------------------------
; DATOS piezas_3ABD: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3abd..0x3acc  (15 bytes)
DATA_piezas_3ABD:
	defb 0e0h,000h,000h,008h,054h,0f5h,010h,000h,03eh,03ch,0eeh,000h,000h,030h,04fh	; 3abd  ....T...><...0O

; ----------------------------------------------------------------------
; DATOS figura_3ACC: Una figura de 2 piezas
;   0x3acc..0x3acf  (3 bytes)
DATA_figura_3ACC:
	defb 082h,0cfh,03ah	; 3acc

; ----------------------------------------------------------------------
; DATOS piezas_3ACF: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3acf..0x3ad9  (10 bytes)
DATA_piezas_3ACF:
	defb 0eeh,000h,000h,082h,054h,0e0h,000h,000h,0bah,055h	; 3acf  ....T....U

; ----------------------------------------------------------------------
; DATOS figura_3AD9: Una figura de 2 piezas
;   0x3ad9..0x3adc  (3 bytes)
DATA_figura_3AD9:
	defb 082h,0dch,03ah	; 3ad9

; ----------------------------------------------------------------------
; DATOS piezas_3ADC: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3adc..0x3ae6  (10 bytes)
DATA_piezas_3ADC:
	defb 0eeh,000h,000h,0eah,054h,0e0h,000h,000h,02eh,056h	; 3adc  ....T....V

; ----------------------------------------------------------------------
; DATOS figura_3AE6: Una figura de 2 piezas
;   0x3ae6..0x3ae9  (3 bytes)
DATA_figura_3AE6:
	defb 082h,0e9h,03ah	; 3ae6

; ----------------------------------------------------------------------
; DATOS piezas_3AE9: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3ae9..0x3af3  (10 bytes)
DATA_piezas_3AE9:
	defb 0eeh,000h,000h,052h,055h,0e0h,000h,000h,0a8h,056h	; 3ae9  ...RU....V

; ----------------------------------------------------------------------
; DATOS figura_3AF3: Una figura de 2 piezas
;   0x3af3..0x3af6  (3 bytes)
DATA_figura_3AF3:
	defb 082h,0f6h,03ah	; 3af3

; ----------------------------------------------------------------------
; DATOS piezas_3AF6: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3af6..0x3b00  (10 bytes)
DATA_piezas_3AF6:
	defb 0eeh,000h,000h,082h,054h,0e0h,000h,000h,01ch,057h	; 3af6  ....T....W

; ----------------------------------------------------------------------
; DATOS figura_3B00: Una figura de 3 piezas
;   0x3b00..0x3b03  (3 bytes)
DATA_figura_3B00:
	defb 083h,003h,03bh	; 3b00

; ----------------------------------------------------------------------
; DATOS piezas_3B03: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3b03..0x3b12  (15 bytes)
DATA_piezas_3B03:
	defb 0f1h,000h,000h,02ch,03ch,0eeh,000h,000h,0eah,054h,0e0h,000h,000h,096h,057h	; 3b03  ...,<....T....W

; ----------------------------------------------------------------------
; DATOS figura_3B12: Una figura de 3 piezas
;   0x3b12..0x3b15  (3 bytes)
DATA_figura_3B12:
	defb 083h,015h,03bh	; 3b12

; ----------------------------------------------------------------------
; DATOS piezas_3B15: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3b15..0x3b24  (15 bytes)
DATA_piezas_3B15:
	defb 0f7h,000h,000h,03eh,03ch,0eeh,000h,000h,052h,055h,0e0h,000h,000h,010h,058h	; 3b15  ...><...RU....X

; ----------------------------------------------------------------------
; DATOS figura_3B24: Una figura de 2 piezas
;   0x3b24..0x3b27  (3 bytes)
DATA_figura_3B24:
	defb 082h,027h,03bh	; 3b24

; ----------------------------------------------------------------------
; DATOS piezas_3B27: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3b27..0x3b31  (10 bytes)
DATA_piezas_3B27:
	defb 000h,000h,000h,058h,03ch,0e0h,000h,000h,042h,05ah	; 3b27  ...X<...BZ

; ----------------------------------------------------------------------
; DATOS figura_3B31: Una figura de 2 piezas
;   0x3b31..0x3b34  (3 bytes)
DATA_figura_3B31:
	defb 082h,034h,03bh	; 3b31

; ----------------------------------------------------------------------
; DATOS piezas_3B34: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3b34..0x3b3e  (10 bytes)
DATA_piezas_3B34:
	defb 000h,000h,000h,058h,03ch,0e0h,000h,000h,004h,05bh	; 3b34  ...X<....[

; ----------------------------------------------------------------------
; DATOS figura_3B3E: Una figura de 2 piezas
;   0x3b3e..0x3b41  (3 bytes)
DATA_figura_3B3E:
	defb 082h,041h,03bh	; 3b3e

; ----------------------------------------------------------------------
; DATOS piezas_3B41: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3b41..0x3b4b  (10 bytes)
DATA_piezas_3B41:
	defb 0eeh,000h,000h,0eah,054h,0e0h,000h,000h,08ah,058h	; 3b41  ....T....X

; ----------------------------------------------------------------------
; DATOS figura_3B4B: Una figura de 2 piezas
;   0x3b4b..0x3b4e  (3 bytes)
DATA_figura_3B4B:
	defb 082h,04eh,03bh	; 3b4b

; ----------------------------------------------------------------------
; DATOS piezas_3B4E: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3b4e..0x3b58  (10 bytes)
DATA_piezas_3B4E:
	defb 0e0h,000h,000h,0ech,058h,0eeh,000h,000h,0eah,054h	; 3b4e  ....X....T

; ----------------------------------------------------------------------
; DATOS figura_3B58: Una figura de 3 piezas
;   0x3b58..0x3b5b  (3 bytes)
DATA_figura_3B58:
	defb 083h,05bh,03bh	; 3b58

; ----------------------------------------------------------------------
; DATOS piezas_3B5B: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3b5b..0x3b6a  (15 bytes)
DATA_piezas_3B5B:
	defb 0edh,000h,000h,02ch,03ch,0eeh,000h,000h,0eah,054h,0e0h,000h,000h,04eh,059h	; 3b5b  ...,<....T...NY

; ----------------------------------------------------------------------
; DATOS figura_3B6A: Una figura de 3 piezas
;   0x3b6a..0x3b6d  (3 bytes)
DATA_figura_3B6A:
	defb 083h,06dh,03bh	; 3b6a

; ----------------------------------------------------------------------
; DATOS piezas_3B6D: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3b6d..0x3b7c  (15 bytes)
DATA_piezas_3B6D:
	defb 0f7h,000h,000h,03eh,03ch,0eeh,000h,000h,0eah,054h,0e0h,000h,000h,0c8h,059h	; 3b6d  ...><....T....Y

; ----------------------------------------------------------------------
; DATOS figura_3B7C: Una figura de 2 piezas
;   0x3b7c..0x3b7f  (3 bytes)
DATA_figura_3B7C:
	defb 082h,07fh,03bh	; 3b7c

; ----------------------------------------------------------------------
; DATOS piezas_3B7F: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3b7f..0x3b89  (10 bytes)
DATA_piezas_3B7F:
	defb 0eeh,000h,000h,0c6h,05bh,0e0h,000h,000h,0e0h,05dh	; 3b7f  ....[....]

; ----------------------------------------------------------------------
; DATOS figura_3B89: Una figura de 2 piezas
;   0x3b89..0x3b8c  (3 bytes)
DATA_figura_3B89:
	defb 082h,08ch,03bh	; 3b89

; ----------------------------------------------------------------------
; DATOS piezas_3B8C: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3b8c..0x3b96  (10 bytes)
DATA_piezas_3B8C:
	defb 0eeh,000h,000h,02eh,05ch,0e0h,000h,000h,072h,05dh	; 3b8c  ....\...r]

; ----------------------------------------------------------------------
; DATOS figura_3B96: Una figura de 2 piezas
;   0x3b96..0x3b99  (3 bytes)
DATA_figura_3B96:
	defb 082h,099h,03bh	; 3b96

; ----------------------------------------------------------------------
; DATOS piezas_3B99: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3b99..0x3ba3  (10 bytes)
DATA_piezas_3B99:
	defb 0eeh,000h,000h,096h,05ch,0e0h,000h,000h,0feh,05ch	; 3b99  ....\....\

; ----------------------------------------------------------------------
; DATOS figura_3BA3: Una figura de 2 piezas
;   0x3ba3..0x3ba6  (3 bytes)
DATA_figura_3BA3:
	defb 082h,0a6h,03bh	; 3ba3

; ----------------------------------------------------------------------
; DATOS piezas_3BA6: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3ba6..0x3bb0  (10 bytes)
DATA_piezas_3BA6:
	defb 0eeh,000h,000h,0c6h,05bh,0e0h,000h,000h,054h,05eh	; 3ba6  ....[...T^

; ----------------------------------------------------------------------
; DATOS figura_3BB0: Una figura de 3 piezas
;   0x3bb0..0x3bb3  (3 bytes)
DATA_figura_3BB0:
	defb 083h,0b3h,03bh	; 3bb0

; ----------------------------------------------------------------------
; DATOS piezas_3BB3: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3bb3..0x3bc2  (15 bytes)
DATA_piezas_3BB3:
	defb 0eeh,000h,000h,02eh,05ch,0f1h,000h,000h,02ch,03ch,0e0h,000h,000h,0ceh,05eh	; 3bb3  ....\...,<....^

; ----------------------------------------------------------------------
; DATOS figura_3BC2: Una figura de 3 piezas
;   0x3bc2..0x3bc5  (3 bytes)
DATA_figura_3BC2:
	defb 083h,0c5h,03bh	; 3bc2

; ----------------------------------------------------------------------
; DATOS piezas_3BC5: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3bc5..0x3bd4  (15 bytes)
DATA_piezas_3BC5:
	defb 0eeh,000h,000h,096h,05ch,0f8h,000h,000h,03eh,03ch,0e0h,000h,000h,03ch,05fh	; 3bc5  ....\...><...<_

; ----------------------------------------------------------------------
; DATOS figura_3BD4: Una figura de 2 piezas
;   0x3bd4..0x3bd7  (3 bytes)
DATA_figura_3BD4:
	defb 082h,0d7h,03bh	; 3bd4

; ----------------------------------------------------------------------
; DATOS piezas_3BD7: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3bd7..0x3be1  (10 bytes)
DATA_piezas_3BD7:
	defb 000h,000h,000h,058h,03ch,0e0h,000h,000h,068h,061h	; 3bd7  ...X<...ha

; ----------------------------------------------------------------------
; DATOS figura_3BE1: Una figura de 2 piezas
;   0x3be1..0x3be4  (3 bytes)
DATA_figura_3BE1:
	defb 082h,0e4h,03bh	; 3be1

; ----------------------------------------------------------------------
; DATOS piezas_3BE4: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3be4..0x3bee  (10 bytes)
DATA_piezas_3BE4:
	defb 000h,000h,000h,058h,03ch,0e0h,000h,000h,024h,062h	; 3be4  ...X<...$b

; ----------------------------------------------------------------------
; DATOS figura_3BEE: Una figura de 2 piezas
;   0x3bee..0x3bf1  (3 bytes)
DATA_figura_3BEE:
	defb 082h,0f1h,03bh	; 3bee

; ----------------------------------------------------------------------
; DATOS piezas_3BF1: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3bf1..0x3bfb  (10 bytes)
DATA_piezas_3BF1:
	defb 0eeh,000h,000h,02eh,05ch,0e0h,000h,000h,0b6h,05fh	; 3bf1  ....\...._

; ----------------------------------------------------------------------
; DATOS figura_3BFB: Una figura de 2 piezas
;   0x3bfb..0x3bfe  (3 bytes)
DATA_figura_3BFB:
	defb 082h,0feh,03bh	; 3bfb

; ----------------------------------------------------------------------
; DATOS piezas_3BFE: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3bfe..0x3c08  (10 bytes)
DATA_piezas_3BFE:
	defb 0e0h,000h,000h,01eh,060h,0eeh,000h,000h,02eh,05ch	; 3bfe  ....`....\

; ----------------------------------------------------------------------
; DATOS figura_3C08: Una figura de 3 piezas
;   0x3c08..0x3c0b  (3 bytes)
DATA_figura_3C08:
	defb 083h,00bh,03ch	; 3c08

; ----------------------------------------------------------------------
; DATOS piezas_3C0B: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3c0b..0x3c1a  (15 bytes)
DATA_piezas_3C0B:
	defb 0eeh,000h,000h,02eh,05ch,0e0h,000h,000h,080h,060h,0eeh,000h,000h,02ch,03ch	; 3c0b  ....\....`...,<

; ----------------------------------------------------------------------
; DATOS figura_3C1A: Una figura de 3 piezas
;   0x3c1a..0x3c1d  (3 bytes)
DATA_figura_3C1A:
	defb 083h,01dh,03ch	; 3c1a

; ----------------------------------------------------------------------
; DATOS piezas_3C1D: De cada pieza: su Y, su X, su X del reves y su dibujo
;   0x3c1d..0x3c2c  (15 bytes)
DATA_piezas_3C1D:
	defb 0eeh,000h,000h,02eh,05ch,0e0h,000h,000h,0eeh,060h,0f8h,000h,000h,03eh,03ch	; 3c1d  ....\....`...><

; ----------------------------------------------------------------------
; DATOS dibujo_3C2C: Un dibujo de 8 por 8 puntos, con su mascara
;   0x3c2c..0x3c3e  (18 bytes)
DATA_dibujo_3C2C:
	defb 002h,008h,000h,000h,001h,00ch,012h,0c2h,025h,0e1h,016h,0e1h,025h,0e1h,012h,0c2h	; 3c2c  ........%...%...
	defb 001h,00ch	; 3c3c

; ----------------------------------------------------------------------
; DATOS dibujo_3C3E: Un dibujo de 8 por 8 puntos, con su mascara
;   0x3c3e..0x3c50  (18 bytes)
DATA_dibujo_3C3E:
	defb 002h,008h,000h,000h,000h,000h,001h,00ch,012h,0c2h,025h,0e1h,016h,0e1h,025h,0e1h	; 3c3e  ..........%...%.
	defb 003h,00eh	; 3c4e

; ----------------------------------------------------------------------
; DATOS dibujo_3C50: Un dibujo de 8 por 3 puntos, con su mascara
;   0x3c50..0x3c58  (8 bytes)
DATA_dibujo_3C50:
	defb 002h,003h,003h,008h,00fh,00eh,003h,008h	; 3c50  ........

; ----------------------------------------------------------------------
; DATOS dibujo_3C58: Un dibujo de 24 por 3 puntos, con su mascara
;   0x3c58..0x3c6c  (20 bytes)
DATA_dibujo_3C58:
	defb 006h,003h,000h,003h,00fh,00eh,00ch,000h,000h,00fh,00fh,00fh,00fh,000h,000h,001h	; 3c58  ................
	defb 00fh,00dh,00eh,000h	; 3c68

; ----------------------------------------------------------------------
; DATOS dibujo_3C6C: Un dibujo de 24 por 18 puntos, con su mascara
;   0x3c6c..0x3cda  (110 bytes)
DATA_dibujo_3C6C:
	defb 006h,012h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,001h	; 3c6c  ................
	defb 0dah,008h,000h,000h,000h,001h,0fdh,08ch,000h,000h,000h,001h,0feh,00ch,000h,000h	; 3c7c  ................
	defb 000h,001h,06fh,04bh,000h,000h,000h,000h,00fh,0f0h,008h,000h,000h,000h,04bh,078h	; 3c8c  ..oK..........Kx
	defb 084h,000h,000h,000h,069h,03ch,0c2h,000h,000h,003h,069h,003h,0c2h,000h,000h,03ch	; 3c9c  ....i<....i....<
	defb 0c2h,001h,0c2h,000h,00fh,0f8h,00ch,001h,0c2h,000h,04fh,00fh,000h,000h,04ah,000h	; 3cac  ..........O...J.
	defb 00eh,000h,000h,000h,04eh,000h,007h,000h,000h,000h,00eh,000h,003h,000h,000h,000h	; 3cbc  ....N...........
	defb 04fh,000h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,001h,00ch	; 3ccc  O.............

; ----------------------------------------------------------------------
; DATOS dibujo_3CDA: Un dibujo de 24 por 18 puntos, con su mascara
;   0x3cda..0x3d48  (110 bytes)
DATA_dibujo_3CDA:
	defb 006h,012h,000h,000h,000h,008h,000h,000h,000h,000h,05ah,08ch,000h,000h,000h,001h	; 3cda  ..........Z.....
	defb 0fdh,08ch,000h,000h,000h,001h,0fdh,08ch,000h,000h,000h,000h,07dh,00ch,000h,000h	; 3cea  ............}...
	defb 000h,000h,00fh,084h,000h,000h,000h,000h,03ch,084h,000h,000h,000h,000h,016h,084h	; 3cfa  ........<.......
	defb 000h,000h,000h,000h,016h,084h,000h,000h,000h,000h,025h,0c2h,000h,000h,000h,000h	; 3d0a  ..........%.....
	defb 025h,0c2h,000h,000h,000h,000h,05ah,084h,000h,000h,000h,001h,0b4h,008h,000h,000h	; 3d1a  %.....Z.........
	defb 000h,003h,02fh,000h,000h,000h,000h,007h,00eh,000h,000h,000h,000h,007h,08fh,000h	; 3d2a  ../.............
	defb 000h,000h,000h,003h,00fh,008h,000h,000h,000h,000h,00fh,008h,000h,000h	; 3d3a  ..............

; ----------------------------------------------------------------------
; DATOS dibujo_3D48: Un dibujo de 24 por 18 puntos, con su mascara
;   0x3d48..0x3db6  (110 bytes)
DATA_dibujo_3D48:
	defb 006h,012h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,001h	; 3d48  ................
	defb 0dah,008h,000h,000h,000h,001h,0fdh,08ch,000h,000h,000h,001h,0fbh,08eh,000h,000h	; 3d58  ................
	defb 000h,000h,07bh,069h,000h,000h,000h,000h,00fh,078h,008h,000h,000h,000h,078h,078h	; 3d68  ..{i.....x....xx
	defb 084h,000h,000h,000h,069h,03ch,0c2h,000h,000h,003h,069h,003h,0c2h,000h,000h,03ch	; 3d78  ....i<....i....<
	defb 0c2h,001h,0c2h,000h,003h,0f0h,00ch,001h,0c2h,000h,01fh,00fh,000h,000h,04ah,000h	; 3d88  ..............J.
	defb 04fh,000h,000h,000h,04eh,000h,006h,000h,000h,000h,00eh,000h,007h,000h,000h,000h	; 3d98  O...N...........
	defb 04fh,000h,003h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,001h,00ch	; 3da8  O.............

; ----------------------------------------------------------------------
; DATOS dibujo_3DB6: Un dibujo de 24 por 19 puntos, con su mascara
;   0x3db6..0x3e2a  (116 bytes)
DATA_dibujo_3DB6:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h	; 3db6  ................
	defb 00fh,00eh,000h,000h,000h,000h,00fh,04ah,000h,000h,000h,000h,02dh,084h,000h,000h	; 3dc6  .......J....-...
	defb 000h,000h,01eh,0c2h,000h,000h,000h,000h,007h,0c2h,000h,000h,000h,003h,01eh,00ch	; 3dd6  ................
	defb 000h,000h,000h,034h,05eh,086h,000h,000h,000h,078h,05eh,0a7h,000h,000h,001h,0e1h	; 3de6  ...4^....x^.....
	defb 0e7h,06fh,000h,000h,012h,0c3h,0f7h,0deh,008h,000h,012h,00dh,0f7h,0deh,009h,008h	; 3df6  .o..............
	defb 012h,009h,0f7h,09eh,096h,084h,012h,009h,0f7h,08dh,0c3h,084h,012h,008h,07bh,008h	; 3e06  ..............{.
	defb 00dh,008h,012h,084h,052h,000h,000h,000h,012h,084h,000h,000h,000h,000h,001h,008h	; 3e16  ....R...........
	defb 000h,000h,000h,000h	; 3e26

; ----------------------------------------------------------------------
; DATOS dibujo_3E2A: Un dibujo de 16 por 20 puntos, con su mascara
;   0x3e2a..0x3e7c  (82 bytes)
DATA_dibujo_3E2A:
	defb 004h,014h,000h,000h,007h,00ch,000h,000h,00fh,00eh,000h,000h,00fh,04ah,000h,000h	; 3e2a  .............J..
	defb 02dh,084h,000h,000h,01eh,0c2h,000h,000h,007h,0c2h,000h,000h,016h,00ch,000h,000h	; 3e3a  -...............
	defb 04fh,000h,000h,001h,0bch,008h,000h,001h,0bch,008h,000h,013h,078h,00ch,000h,013h	; 3e4a  O...........x...
	defb 069h,08ch,000h,013h,069h,08ch,000h,013h,04bh,08ch,000h,001h,069h,008h,000h,001h	; 3e5a  i...i...K...i...
	defb 0b4h,00ch,000h,000h,012h,0c2h,000h,000h,001h,0c2h,000h,000h,000h,00ch,000h,000h	; 3e6a  ................
	defb 000h,000h	; 3e7a

; ----------------------------------------------------------------------
; DATOS dibujo_3E7C: Un dibujo de 24 por 19 puntos, con su mascara
;   0x3e7c..0x3ef0  (116 bytes)
DATA_dibujo_3E7C:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h	; 3e7c  ................
	defb 00fh,00eh,000h,000h,000h,000h,00fh,04ah,000h,000h,000h,000h,02dh,084h,000h,000h	; 3e8c  .......J....-...
	defb 000h,000h,01eh,0c2h,000h,000h,000h,000h,007h,0c2h,000h,000h,000h,000h,016h,00ch	; 3e9c  ................
	defb 000h,000h,000h,003h,06fh,008h,000h,000h,000h,025h,0deh,084h,000h,000h,000h,069h	; 3eac  ....o....%.....i
	defb 0deh,0c2h,000h,000h,001h,0e1h,0efh,0c2h,000h,000h,012h,087h,0efh,0e1h,009h,008h	; 3ebc  ................
	defb 012h,085h,0feh,078h,096h,084h,012h,009h,0fdh,09eh,0c3h,084h,012h,008h,07dh,009h	; 3ecc  ...x..........}.
	defb 00ch,008h,012h,084h,043h,000h,000h,000h,012h,084h,000h,000h,000h,000h,001h,008h	; 3edc  ....C...........
	defb 000h,000h,000h,000h	; 3eec

; ----------------------------------------------------------------------
; DATOS dibujo_3EF0: Un dibujo de 24 por 19 puntos, con su mascara
;   0x3ef0..0x3f64  (116 bytes)
DATA_dibujo_3EF0:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h	; 3ef0  ................
	defb 00fh,00eh,000h,000h,000h,000h,00fh,04ah,000h,000h,000h,000h,02dh,084h,000h,000h	; 3f00  .......J....-...
	defb 000h,000h,01eh,0c2h,000h,000h,000h,000h,007h,0c2h,000h,000h,000h,003h,01eh,00ch	; 3f10  ................
	defb 000h,000h,000h,034h,05eh,086h,000h,000h,000h,078h,05eh,0a7h,000h,000h,001h,0e1h	; 3f20  ...4^....x^.....
	defb 0e7h,06fh,000h,000h,012h,0c3h,0f7h,0deh,008h,000h,012h,00dh,0f7h,0deh,008h,00ch	; 3f30  .o..............
	defb 012h,009h,0f7h,09eh,087h,0c2h,012h,009h,0f7h,08dh,0e1h,02dh,012h,008h,07bh,008h	; 3f40  ...........-..{.
	defb 00eh,002h,012h,084h,052h,000h,000h,000h,012h,084h,000h,000h,000h,000h,001h,008h	; 3f50  ....R...........
	defb 000h,000h,000h,000h	; 3f60

; ----------------------------------------------------------------------
; DATOS dibujo_3F64: Un dibujo de 24 por 19 puntos, con su mascara
;   0x3f64..0x3fd8  (116 bytes)
DATA_dibujo_3F64:
	defb 006h,013h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 3f64  ................
	defb 00fh,04ah,000h,000h,000h,000h,02dh,084h,000h,000h,000h,000h,01eh,0c2h,000h,000h	; 3f74  .J....-.........
	defb 000h,000h,007h,0c2h,000h,000h,000h,000h,016h,00ch,000h,000h,000h,000h,04fh,000h	; 3f84  ..............O.
	defb 000h,000h,000h,001h,0bch,008h,000h,000h,000h,001h,0bch,008h,000h,000h,000h,013h	; 3f94  ................
	defb 078h,00ch,000h,000h,000h,013h,069h,08ch,000h,000h,000h,013h,069h,08eh,000h,000h	; 3fa4  x.....i.....i...
	defb 000h,013h,04bh,0adh,000h,000h,000h,001h,069h,03ch,00ch,000h,000h,001h,0b4h,00fh	; 3fb4  ..K.....i<......
	defb 0c2h,000h,000h,000h,012h,0c0h,02dh,000h,000h,000h,001h,0c2h,002h,000h,000h,000h	; 3fc4  ......-.........
	defb 000h,00ch,000h,000h	; 3fd4

; ----------------------------------------------------------------------
; DATOS dibujo_3FD8: Un dibujo de 24 por 20 puntos, con su mascara
;   0x3fd8..0x4052  (122 bytes)
DATA_dibujo_3FD8:
	defb 006h,014h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h	; 3fd8  ................
	defb 00fh,00eh,000h,000h,000h,000h,00fh,04ah,000h,000h,000h,000h,02dh,084h,000h,000h	; 3fe8  .......J....-...
	defb 000h,000h,01eh,0c2h,000h,000h,000h,000h,007h,0c2h,000h,000h,000h,000h,016h,00ch	; 3ff8  ................
	defb 000h,000h,000h,000h,06fh,008h,000h,000h,000h,001h,0deh,084h,000h,000h,000h,001h	; 4008  ....o...........
	defb 0deh,0c2h,000h,000h,000h,001h,0efh,0c2h,000h,000h,000h,001h,0efh,0e1h,009h,008h	; 4018  ................
	defb 000h,001h,0feh,078h,096h,084h,000h,001h,0fdh,09eh,0c3h,084h,000h,000h,07dh,02dh	; 4028  ...x..........}-
	defb 00ch,008h,000h,000h,016h,01eh,00ch,000h,000h,000h,000h,001h,0c2h,000h,000h,000h	; 4038  ................
	defb 000h,000h,02dh,000h,000h,000h,000h,000h,002h,000h	; 4048  ..-.......

; ----------------------------------------------------------------------
; DATOS dibujo_4052: Un dibujo de 24 por 19 puntos, con su mascara
;   0x4052..0x40c6  (116 bytes)
DATA_dibujo_4052:
	defb 006h,013h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 4052  ................
	defb 00fh,04ah,000h,000h,000h,000h,02dh,084h,000h,000h,000h,000h,01eh,0c2h,000h,000h	; 4062  .J....-.........
	defb 000h,000h,007h,0c2h,000h,000h,000h,000h,016h,00ch,000h,000h,000h,000h,04fh,000h	; 4072  ..............O.
	defb 000h,000h,000h,001h,0bch,008h,000h,000h,000h,001h,0bch,008h,000h,000h,000h,013h	; 4082  ................
	defb 078h,00ch,000h,000h,000h,013h,069h,08ch,000h,000h,000h,013h,069h,08ch,00eh,000h	; 4092  x.....i.....i...
	defb 000h,013h,04bh,08fh,0e1h,000h,000h,001h,078h,02dh,0b4h,008h,000h,001h,0b4h,0f0h	; 40a2  ..K.....x-......
	defb 078h,008h,000h,000h,003h,00fh,0b4h,008h,000h,000h,000h,001h,0e1h,000h,000h,000h	; 40b2  x...............
	defb 000h,000h,00eh,000h	; 40c2

; ----------------------------------------------------------------------
; DATOS dibujo_40C6: Un dibujo de 24 por 16 puntos, con su mascara
;   0x40c6..0x4128  (98 bytes)
DATA_dibujo_40C6:
	defb 006h,010h,000h,000h,003h,00eh,000h,000h,000h,000h,007h,00fh,000h,000h,000h,000h	; 40c6  ................
	defb 007h,02dh,000h,000h,000h,000h,016h,04ah,000h,000h,000h,000h,007h,0e1h,000h,000h	; 40d6  .-.....J........
	defb 000h,000h,003h,069h,000h,000h,000h,000h,007h,086h,000h,000h,000h,000h,04fh,000h	; 40e6  ...i..........O.
	defb 000h,000h,000h,000h,03ch,008h,001h,008h,000h,001h,0bch,084h,016h,086h,000h,001h	; 40f6  ....<...........
	defb 0deh,0c3h,078h,0a5h,000h,001h,0edh,0f0h,0c3h,04ah,000h,001h,0fdh,078h,00fh,00ch	; 4106  ..x......J...x..
	defb 000h,001h,0fbh,08fh,00ch,000h,000h,000h,07bh,008h,000h,000h,000h,000h,025h,000h	; 4116  ........{.....%.
	defb 000h,000h	; 4126

; ----------------------------------------------------------------------
; DATOS dibujo_4128: Un dibujo de 24 por 19 puntos, con su mascara
;   0x4128..0x419c  (116 bytes)
DATA_dibujo_4128:
	defb 006h,013h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 4128  ................
	defb 00fh,04ah,000h,000h,000h,000h,02dh,084h,000h,000h,000h,000h,01eh,0c2h,000h,000h	; 4138  .J....-.........
	defb 000h,000h,007h,0c2h,000h,000h,000h,000h,016h,00ch,000h,000h,000h,000h,04fh,000h	; 4148  ..............O.
	defb 000h,000h,000h,001h,0bch,008h,000h,000h,000h,001h,0bch,008h,000h,000h,000h,013h	; 4158  ................
	defb 078h,00ch,000h,000h,000h,013h,069h,08eh,000h,000h,000h,013h,069h,0adh,001h,008h	; 4168  x.....i.....i...
	defb 000h,013h,04bh,0bch,01eh,084h,000h,001h,069h,01eh,0c3h,048h,000h,001h,0b4h,00dh	; 4178  ..K.....i..H....
	defb 00ch,000h,000h,000h,012h,0c2h,000h,000h,000h,000h,001h,0c2h,000h,000h,000h,000h	; 4188  ................
	defb 000h,00ch,000h,000h	; 4198

; ----------------------------------------------------------------------
; DATOS dibujo_419C: Un dibujo de 24 por 20 puntos, con su mascara
;   0x419c..0x4216  (122 bytes)
DATA_dibujo_419C:
	defb 006h,014h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 419c  ................
	defb 00fh,04ah,000h,000h,000h,000h,02dh,084h,000h,000h,000h,000h,01eh,0c2h,000h,000h	; 41ac  .J....-.........
	defb 000h,000h,007h,0c2h,000h,000h,000h,000h,016h,00ch,000h,000h,000h,000h,04fh,000h	; 41bc  ..............O.
	defb 000h,000h,000h,001h,0bch,008h,000h,000h,000h,001h,0bch,008h,000h,000h,000h,013h	; 41cc  ................
	defb 078h,00ch,000h,000h,000h,013h,069h,08ch,000h,000h,000h,013h,069h,08ch,000h,000h	; 41dc  x.....i.....i...
	defb 000h,013h,04bh,08ch,000h,000h,000h,001h,069h,00eh,000h,000h,000h,001h,0b4h,02dh	; 41ec  ..K.....i......-
	defb 000h,000h,000h,000h,012h,0d2h,00ch,000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h	; 41fc  ................
	defb 000h,00ch,02dh,000h,000h,000h,000h,000h,002h,000h	; 420c  ..-.......

; ----------------------------------------------------------------------
; DATOS dibujo_4216: Un dibujo de 24 por 17 puntos, con su mascara
;   0x4216..0x427e  (104 bytes)
DATA_dibujo_4216:
	defb 006h,011h,000h,000h,000h,000h,000h,006h,003h,008h,007h,00ch,000h,069h,034h,084h	; 4216  .............i4.
	defb 00fh,00eh,001h,0e1h,05ah,0c2h,00fh,04ah,012h,086h,03ch,0c2h,02dh,084h,03ch,008h	; 4226  ....Z..J..<.-.<.
	defb 01eh,0c2h,00fh,0c3h,0e1h,000h,05ah,084h,016h,03ch,0c2h,000h,069h,008h,007h,0f0h	; 4236  ......Z..<..i...
	defb 084h,000h,016h,009h,05eh,0e1h,008h,000h,012h,096h,06fh,0c3h,000h,000h,001h,0f0h	; 4246  ....^.....o.....
	defb 07fh,03fh,008h,000h,000h,069h,03fh,0fbh,008h,000h,000h,006h,013h,0fbh,008h,000h	; 4256  .?...i?.........
	defb 000h,000h,001h,0fdh,08ch,000h,000h,000h,000h,07ch,08ch,000h,000h,000h,000h,036h	; 4266  .........|.....6
	defb 08ch,000h,000h,000h,000h,020h,008h,000h	; 4276  ..... ..

; ----------------------------------------------------------------------
; DATOS dibujo_427E: Un dibujo de 24 por 19 puntos, con su mascara
;   0x427e..0x42f2  (116 bytes)
DATA_dibujo_427E:
	defb 006h,013h,000h,000h,000h,000h,000h,006h,000h,000h,00fh,008h,000h,069h,000h,001h	; 427e  .............i..
	defb 00fh,00ch,001h,0e1h,000h,001h,00fh,084h,001h,0c2h,000h,001h,05ah,008h,012h,00ch	; 428e  ............Z...
	defb 000h,001h,03ch,084h,025h,000h,000h,007h,01eh,087h,069h,000h,000h,05bh,04bh,03ch	; 429e  ..<.%.....i..[K<
	defb 0c2h,000h,001h,0e1h,0bch,078h,00ch,000h,012h,0e1h,0cfh,08fh,000h,000h,034h,097h	; 42ae  .....x........4.
	defb 0ffh,08ch,000h,000h,078h,03dh,0ffh,008h,000h,000h,069h,07dh,0ffh,008h,000h,000h	; 42be  ....x=....i}....
	defb 04ah,035h,0efh,000h,000h,000h,04ah,036h,0efh,000h,000h,000h,069h,012h,0cah,000h	; 42ce  J5....J6....i...
	defb 000h,000h,078h,008h,000h,000h,000h,000h,069h,000h,000h,000h,000h,000h,006h,000h	; 42de  ..x.....i.......
	defb 000h,000h,000h,000h	; 42ee

; ----------------------------------------------------------------------
; DATOS dibujo_42F2: Un dibujo de 24 por 32 puntos, con su mascara
;   0x42f2..0x43b4  (194 bytes)
DATA_dibujo_42F2:
	defb 006h,020h,000h,000h,00fh,008h,005h,000h,000h,001h,00fh,00ch,05ah,008h,000h,001h	; 42f2  . ..........Z...
	defb 01eh,085h,0b4h,008h,000h,001h,05ah,009h,0a5h,000h,000h,001h,03ch,087h,069h,000h	; 4302  ......Z.....<.i.
	defb 000h,000h,01eh,087h,0c2h,000h,000h,000h,025h,03ch,084h,000h,000h,000h,007h,0f0h	; 4312  ........%<......
	defb 008h,000h,000h,000h,03ch,0e1h,000h,000h,000h,000h,03ch,086h,000h,000h,000h,000h	; 4322  ....<.....<.....
	defb 04fh,04eh,000h,000h,000h,000h,07dh,0ceh,000h,000h,000h,000h,07dh,0ceh,000h,000h	; 4332  ON....}.....}...
	defb 000h,000h,036h,0ceh,000h,000h,000h,000h,036h,00ch,000h,000h,000h,000h,007h,08ch	; 4342  ..6.....6.......
	defb 000h,000h,000h,000h,07dh,0c6h,000h,000h,000h,000h,07dh,0ceh,000h,000h,000h,000h	; 4352  ....}.....}.....
	defb 07dh,00eh,000h,000h,000h,000h,007h,04ah,000h,000h,000h,000h,034h,0a5h,000h,000h	; 4362  }......J....4...
	defb 000h,000h,034h,0a5h,000h,000h,000h,000h,012h,0a5h,000h,000h,000h,000h,01eh,0a5h	; 4372  ..4.............
	defb 000h,000h,000h,001h,0f0h,04ah,000h,000h,000h,012h,0c3h,0c2h,000h,000h,001h,03eh	; 4382  .....J.........>
	defb 01eh,084h,000h,000h,001h,08fh,034h,008h,000h,000h,000h,00dh,02fh,000h,000h,000h	; 4392  ......4...../...
	defb 000h,00fh,08eh,000h,000h,000h,000h,006h,00fh,000h,000h,000h,000h,000h,007h,000h	; 43a2  ................
	defb 000h,000h	; 43b2

; ----------------------------------------------------------------------
; DATOS dibujo_43B4: Un dibujo de 24 por 32 puntos, con su mascara
;   0x43b4..0x4476  (194 bytes)
DATA_dibujo_43B4:
	defb 006h,020h,000h,000h,00fh,008h,000h,000h,000h,001h,00fh,00ch,007h,000h,000h,001h	; 43b4  . ..............
	defb 00fh,084h,078h,008h,000h,001h,05ah,009h,05ah,084h,000h,001h,078h,096h,0b4h,084h	; 43c4  ..x...Z.Z...x...
	defb 000h,000h,03ch,096h,0b4h,084h,000h,000h,007h,01ah,078h,008h,000h,000h,02dh,01ah	; 43d4  ..<.......x...-.
	defb 00fh,000h,000h,000h,078h,0b4h,008h,000h,000h,000h,03ch,0f0h,008h,000h,000h,000h	; 43e4  ....x.....<.....
	defb 04fh,069h,000h,000h,000h,000h,07dh,08eh,000h,000h,000h,000h,035h,0ceh,000h,000h	; 43f4  Oi....}.....5...
	defb 000h,000h,036h,0ceh,000h,000h,000h,000h,016h,08ch,000h,000h,000h,000h,027h,00ch	; 4404  ..6...........'.
	defb 000h,000h,000h,000h,07dh,0c6h,000h,000h,000h,000h,07dh,0ceh,000h,000h,000h,000h	; 4414  ....}.....}.....
	defb 035h,08eh,000h,000h,000h,000h,007h,04ah,000h,000h,000h,000h,034h,0a5h,000h,000h	; 4424  5......J....4...
	defb 000h,000h,034h,0a5h,000h,000h,000h,000h,012h,0a5h,000h,000h,000h,000h,016h,0a5h	; 4434  ..4.............
	defb 000h,000h,000h,000h,078h,04ah,000h,000h,000h,001h,0e1h,04ah,000h,000h,000h,001h	; 4444  ....xJ.....J....
	defb 0c3h,084h,000h,000h,000h,013h,00dh,08ch,000h,000h,000h,007h,003h,008h,000h,000h	; 4454  ................
	defb 000h,027h,013h,008h,000h,000h,000h,003h,009h,00ch,000h,000h,000h,001h,008h,00ch	; 4464  .'..............
	defb 000h,000h	; 4474

; ----------------------------------------------------------------------
; DATOS dibujo_4476: Un dibujo de 24 por 32 puntos, con su mascara
;   0x4476..0x4538  (194 bytes)
DATA_dibujo_4476:
	defb 006h,020h,000h,000h,001h,00fh,000h,000h,000h,000h,003h,00fh,008h,000h,000h,000h	; 4476  . ..............
	defb 003h,01eh,008h,000h,000h,000h,003h,0a5h,000h,000h,000h,000h,003h,078h,008h,000h	; 4486  .............x..
	defb 001h,00ch,001h,03ch,008h,000h,012h,0c2h,007h,0c3h,000h,000h,025h,0e1h,05bh,079h	; 4496  ...<........%.[y
	defb 048h,000h,016h,0e1h,0d3h,09fh,08ch,000h,025h,0e1h,0d3h,0ffh,08ch,000h,05ah,0d2h	; 44a6  H.......%.....Z.
	defb 0b5h,0ffh,08ch,000h,069h,03ch,01eh,0ffh,00ch,000h,016h,0e1h,012h,0ffh,08ch,000h	; 44b6  ....i<..........
	defb 001h,00eh,001h,0f7h,08ch,000h,000h,000h,013h,00fh,04ah,000h,000h,000h,012h,0fdh	; 44c6  ..........J.....
	defb 0e9h,000h,000h,000h,035h,0ffh,0bch,008h,000h,000h,017h,0dfh,01eh,084h,000h,000h	; 44d6  ....5...........
	defb 025h,00fh,085h,008h,000h,000h,078h,096h,0c2h,000h,000h,000h,078h,01ah,0c2h,000h	; 44e6  %.....x.....x...
	defb 000h,000h,069h,001h,0c2h,000h,000h,001h,0e1h,001h,0e1h,000h,000h,001h,0c2h,000h	; 44f6  ..i.............
	defb 069h,000h,000h,000h,069h,001h,0c2h,000h,000h,000h,025h,001h,0c2h,000h,000h,000h	; 4506  i...i.....%.....
	defb 034h,008h,04ah,000h,000h,000h,013h,008h,04eh,000h,000h,000h,001h,00ch,00eh,000h	; 4516  4.J.....N.......
	defb 000h,000h,001h,08ch,04fh,000h,000h,000h,003h,008h,007h,000h,000h,000h,003h,000h	; 4526  ....O...........
	defb 003h,008h	; 4536

; ----------------------------------------------------------------------
; DATOS dibujo_4538: Un dibujo de 24 por 38 puntos, con su mascara
;   0x4538..0x461e  (230 bytes)
DATA_dibujo_4538:
	defb 006h,026h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h	; 4538  .&..............
	defb 034h,008h,000h,000h,000h,000h,069h,000h,000h,000h,000h,000h,04ah,000h,000h,000h	; 4548  4.....i.....J...
	defb 000h,001h,085h,00fh,000h,000h,000h,012h,087h,00fh,008h,000h,000h,012h,00bh,01eh	; 4558  ................
	defb 008h,000h,000h,034h,00bh,0a5h,000h,000h,000h,034h,00bh,078h,008h,000h,000h,012h	; 4568  ...4.....4.x....
	defb 085h,03ch,008h,000h,000h,012h,087h,04bh,008h,000h,000h,001h,0c3h,0f0h,048h,000h	; 4578  .<.....K......H.
	defb 000h,001h,0d3h,069h,08ch,000h,000h,000h,05bh,09fh,08ch,000h,000h,000h,035h,0ffh	; 4588  ...i....[.....5.
	defb 08ch,000h,000h,000h,035h,0ffh,00ch,000h,000h,000h,012h,0ffh,08ch,000h,000h,000h	; 4598  ....5...........
	defb 012h,0ffh,08ch,000h,000h,000h,003h,0f7h,04ah,000h,000h,000h,013h,00fh,04ah,000h	; 45a8  ........J.....J.
	defb 000h,000h,012h,0fdh,04ah,000h,000h,000h,035h,0ffh,0adh,000h,000h,000h,017h,0dfh	; 45b8  ....J...5.......
	defb 03ch,008h,000h,000h,069h,00fh,02dh,000h,000h,000h,078h,096h,086h,000h,000h,001h	; 45c8  <...i.-...x.....
	defb 0f0h,03ch,084h,000h,000h,001h,0e1h,012h,0c2h,000h,000h,012h,0c2h,012h,0c2h,000h	; 45d8  .<..............
	defb 000h,012h,084h,001h,0c2h,000h,000h,012h,008h,012h,084h,000h,000h,034h,008h,034h	; 45e8  .............4.4
	defb 008h,000h,000h,025h,000h,025h,000h,000h,000h,027h,000h,04eh,000h,000h,000h,007h	; 45f8  ...%.%...'.N....
	defb 000h,00eh,000h,000h,000h,02fh,000h,04fh,000h,000h,000h,00eh,000h,007h,008h,000h	; 4608  ...../.O........
	defb 000h,00ch,000h,003h,008h,000h	; 4618

; ----------------------------------------------------------------------
; DATOS dibujo_461E: Un dibujo de 24 por 31 puntos, con su mascara
;   0x461e..0x46da  (188 bytes)
DATA_dibujo_461E:
	defb 006h,01fh,000h,003h,008h,000h,000h,000h,000h,034h,084h,000h,000h,000h,000h,069h	; 461e  .........4.....i
	defb 04ah,000h,000h,000h,000h,05ah,087h,007h,008h,000h,000h,05ah,0e1h,00fh,00ch,000h	; 462e  J....Z.....Z....
	defb 000h,025h,03ch,087h,084h,000h,000h,003h,00bh,0d2h,008h,000h,000h,000h,001h,0d2h	; 463e  .%<.............
	defb 084h,000h,000h,000h,012h,0d2h,084h,000h,000h,000h,012h,0a5h,008h,000h,000h,000h	; 464e  ................
	defb 034h,086h,000h,000h,000h,000h,03ch,04eh,000h,000h,000h,000h,04fh,0ceh,000h,000h	; 465e  4.....<N....O...
	defb 000h,000h,07eh,0ceh,000h,000h,000h,000h,07eh,0ceh,000h,000h,000h,000h,07eh,08ch	; 466e  ..~.....~.....~.
	defb 000h,000h,000h,000h,036h,08ch,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h	; 467e  ....6...........
	defb 07eh,08ch,000h,000h,000h,000h,07eh,08ch,000h,000h,000h,000h,035h,08ch,000h,000h	; 468e  ~.....~.....5...
	defb 000h,000h,007h,00ch,000h,000h,000h,000h,034h,084h,000h,000h,000h,000h,034h,084h	; 469e  ........4.....4.
	defb 000h,000h,000h,003h,03ch,084h,000h,000h,001h,02fh,05ah,084h,000h,000h,001h,01eh	; 46ae  ....<..../Z.....
	defb 0f0h,008h,000h,000h,001h,0beh,00fh,000h,000h,000h,001h,00fh,000h,000h,000h,000h	; 46be  ................
	defb 001h,008h,000h,000h,000h,000h,000h,00ch,000h,000h,000h,000h	; 46ce  ............

; ----------------------------------------------------------------------
; DATOS dibujo_46DA: Un dibujo de 24 por 30 puntos, con su mascara
;   0x46da..0x4790  (182 bytes)
DATA_dibujo_46DA:
	defb 006h,01eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00eh,000h,000h,000h	; 46da  ................
	defb 000h,001h,087h,000h,000h,000h,000h,012h,078h,008h,000h,000h,000h,012h,04bh,000h	; 46ea  ........x.....K.
	defb 000h,000h,000h,025h,084h,000h,000h,000h,003h,00fh,084h,000h,000h,000h,007h,01eh	; 46fa  ...%............
	defb 084h,000h,000h,000h,007h,05ah,084h,000h,000h,000h,007h,0b4h,008h,000h,000h,000h	; 470a  .....Z..........
	defb 007h,078h,008h,000h,000h,000h,003h,0e1h,000h,000h,000h,000h,012h,0c2h,000h,000h	; 471a  .x..............
	defb 000h,000h,016h,086h,000h,000h,000h,000h,027h,04eh,000h,000h,000h,000h,037h,0c6h	; 472a  ........'N....7.
	defb 000h,000h,000h,000h,036h,0ceh,000h,000h,000h,000h,036h,0ceh,000h,000h,000h,000h	; 473a  ....6.....6.....
	defb 036h,08ch,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h,07eh,08ch,000h,000h	; 474a  6...........~...
	defb 000h,000h,07eh,08ch,000h,000h,000h,000h,03dh,08ch,000h,000h,001h,008h,04bh,008h	; 475a  ..~.....=.....K.
	defb 000h,000h,007h,04fh,078h,008h,000h,000h,027h,08fh,069h,000h,000h,000h,00fh,078h	; 476a  ...Ox...'.i....x
	defb 069h,000h,000h,000h,00eh,016h,0c2h,000h,000h,000h,004h,001h,04ah,000h,000h,000h	; 477a  i...........J...
	defb 000h,000h,004h,000h,000h,000h	; 478a

; ----------------------------------------------------------------------
; DATOS dibujo_4790: Un dibujo de 24 por 32 puntos, con su mascara
;   0x4790..0x4852  (194 bytes)
DATA_dibujo_4790:
	defb 006h,020h,000h,000h,000h,001h,008h,000h,000h,001h,00eh,01eh,084h,000h,000h,003h	; 4790  . ..............
	defb 00fh,069h,04ah,000h,000h,012h,01eh,0c2h,004h,000h,000h,001h,0b4h,084h,000h,000h	; 47a0  .iJ.............
	defb 000h,012h,0b4h,008h,000h,000h,000h,012h,0d2h,084h,000h,000h,000h,001h,05ah,084h	; 47b0  ..............Z.
	defb 000h,000h,000h,000h,016h,0c2h,000h,000h,000h,000h,027h,0c2h,000h,000h,000h,000h	; 47c0  ..........'.....
	defb 037h,02fh,000h,000h,000h,000h,037h,0e7h,000h,000h,000h,000h,037h,0ebh,000h,000h	; 47d0  7/....7.....7...
	defb 000h,000h,013h,0ebh,000h,000h,000h,000h,013h,0ebh,000h,000h,000h,000h,003h,00eh	; 47e0  ................
	defb 000h,000h,000h,000h,037h,0ebh,000h,000h,000h,000h,05fh,0ebh,000h,000h,000h,000h	; 47f0  ....7....._.....
	defb 05bh,0c6h,000h,000h,000h,001h,0a5h,00ch,000h,000h,000h,012h,078h,084h,000h,000h	; 4800  [...........x...
	defb 000h,012h,078h,008h,000h,000h,000h,025h,0e1h,000h,000h,000h,000h,025h,0c2h,000h	; 4810  ..x....%.....%..
	defb 000h,000h,000h,012h,068h,000h,000h,000h,000h,012h,069h,000h,000h,000h,000h,001h	; 4820  ....h.....i.....
	defb 0a5h,008h,000h,000h,000h,000h,05fh,00ch,000h,000h,000h,000h,007h,00eh,000h,000h	; 4830  ......_.........
	defb 000h,000h,00fh,08ch,000h,000h,000h,000h,00fh,008h,000h,000h,000h,000h,003h,000h	; 4840  ................
	defb 000h,000h	; 4850

; ----------------------------------------------------------------------
; DATOS dibujo_4852: Un dibujo de 24 por 31 puntos, con su mascara
;   0x4852..0x490e  (188 bytes)
DATA_dibujo_4852:
	defb 006h,01fh,000h,000h,000h,000h,003h,008h,000h,000h,007h,00ch,034h,084h,000h,000h	; 4852  ............4...
	defb 00fh,00eh,05ah,0c2h,000h,000h,00fh,04ah,03ch,0c2h,000h,000h,02dh,084h,05ah,0c2h	; 4862  ..Z....J<...-.Z.
	defb 000h,000h,03ch,0c2h,016h,084h,000h,001h,01eh,0c2h,025h,008h,000h,013h,04bh,00ch	; 4872  ..<.......%...K.
	defb 069h,000h,000h,02fh,0e1h,003h,086h,000h,001h,0a7h,0f0h,03ch,008h,000h,012h,0b7h	; 4882  i../.......<....
	defb 078h,0e1h,000h,000h,034h,03fh,096h,0c2h,000h,000h,025h,037h,0e7h,00ch,000h,000h	; 4892  x...4?....%7....
	defb 034h,01ah,0eeh,000h,000h,000h,012h,01ah,0ceh,000h,000h,000h,012h,00bh,02fh,000h	; 48a2  4............./.
	defb 000h,000h,012h,0b6h,0ebh,000h,000h,000h,001h,03eh,0dfh,008h,000h,000h,000h,013h	; 48b2  .........>......
	defb 0c7h,008h,000h,000h,000h,003h,01eh,084h,000h,000h,000h,012h,0d2h,0c2h,000h,000h	; 48c2  ................
	defb 000h,012h,0d2h,0c2h,000h,000h,000h,001h,0c3h,0e1h,000h,000h,000h,003h,0c2h,069h	; 48d2  ...............i
	defb 000h,000h,000h,03ch,085h,0c2h,000h,000h,001h,0e1h,009h,084h,000h,000h,017h,086h	; 48e2  ...<............
	defb 013h,008h,000h,000h,007h,008h,007h,008h,000h,000h,04eh,000h,027h,000h,000h,000h	; 48f2  ..........N.'...
	defb 00eh,000h,00eh,000h,000h,000h,00ch,000h,00ch,000h,000h,000h	; 4902  ............

; ----------------------------------------------------------------------
; DATOS dibujo_490E: Un dibujo de 24 por 18 puntos, con su mascara
;   0x490e..0x497c  (110 bytes)
DATA_dibujo_490E:
	defb 006h,012h,000h,000h,004h,004h,000h,000h,000h,000h,06dh,04eh,000h,000h,000h,001h	; 490e  ..........mN....
	defb 0f7h,0ceh,000h,000h,000h,000h,07bh,00eh,000h,000h,000h,000h,04bh,04ah,000h,000h	; 491e  ......{.....KJ..
	defb 000h,000h,034h,04ah,000h,000h,000h,000h,034h,086h,000h,000h,000h,006h,034h,086h	; 492e  ..4J....4.....4.
	defb 000h,000h,000h,007h,01eh,086h,000h,000h,000h,05fh,0c3h,0c2h,000h,000h,001h,00fh	; 493e  ........._......
	defb 04bh,0c2h,000h,000h,001h,00ch,016h,084h,000h,000h,000h,008h,012h,084h,000h,000h	; 494e  K...............
	defb 000h,000h,001h,084h,000h,000h,000h,000h,001h,08ch,000h,000h,000h,000h,001h,00eh	; 495e  ................
	defb 000h,000h,000h,000h,001h,08fh,000h,000h,000h,000h,000h,00fh,000h,000h	; 496e  ..............

; ----------------------------------------------------------------------
; DATOS dibujo_497C: Un dibujo de 24 por 18 puntos, con su mascara
;   0x497c..0x49ea  (110 bytes)
DATA_dibujo_497C:
	defb 006h,012h,000h,001h,0e5h,04eh,000h,000h,000h,001h,0f7h,0ceh,000h,000h,000h,000h	; 497c  .....N..........
	defb 07fh,00eh,000h,000h,000h,000h,04bh,04ah,000h,000h,000h,000h,03ch,04ah,000h,000h	; 498c  ......KJ....<J..
	defb 000h,000h,078h,04ah,000h,000h,000h,000h,078h,04ah,000h,000h,000h,000h,034h,04ah	; 499c  ..xJ....xJ....4J
	defb 000h,000h,000h,000h,034h,04ah,000h,000h,000h,000h,025h,084h,000h,000h,000h,000h	; 49ac  ....4J....%.....
	defb 069h,084h,000h,000h,000h,000h,069h,084h,000h,000h,000h,000h,05bh,008h,000h,000h	; 49bc  i.....i.....[...
	defb 000h,000h,04fh,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,04fh,00eh	; 49cc  ..O...........O.
	defb 000h,000h,000h,000h,007h,00eh,000h,000h,000h,000h,003h,008h,000h,000h	; 49dc  ..............

; ----------------------------------------------------------------------
; DATOS dibujo_49EA: Un dibujo de 24 por 18 puntos, con su mascara
;   0x49ea..0x4a58  (110 bytes)
DATA_dibujo_49EA:
	defb 006h,012h,000h,000h,008h,004h,000h,000h,000h,001h,0a5h,04eh,000h,000h,000h,001h	; 49ea  ...........N....
	defb 0f7h,0ceh,000h,000h,000h,001h,0f7h,00eh,000h,000h,000h,000h,04fh,02dh,000h,000h	; 49fa  ............O-..
	defb 000h,000h,03ch,069h,000h,000h,000h,000h,078h,078h,008h,000h,001h,00ch,078h,078h	; 4a0a  ..<i....xx....xx
	defb 008h,000h,001h,00eh,069h,034h,084h,000h,013h,06dh,069h,012h,084h,000h,007h,016h	; 4a1a  ....i4...mi.....
	defb 0e1h,034h,008h,000h,002h,001h,0c2h,034h,008h,000h,000h,000h,00ch,012h,008h,000h	; 4a2a  .4.....4........
	defb 000h,000h,000h,013h,008h,000h,000h,000h,000h,003h,008h,000h,000h,000h,000h,003h	; 4a3a  ................
	defb 00ch,000h,000h,000h,000h,013h,00eh,000h,000h,000h,000h,001h,00eh,000h	; 4a4a  ..............

; ----------------------------------------------------------------------
; DATOS dibujo_4A58: Un dibujo de 24 por 19 puntos, con su mascara
;   0x4a58..0x4acc  (116 bytes)
DATA_dibujo_4A58:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h	; 4a58  ................
	defb 00fh,00eh,000h,000h,000h,000h,01eh,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h	; 4a68  ............K...
	defb 000h,000h,03ch,04ah,000h,000h,000h,000h,016h,0c2h,000h,000h,000h,001h,03ch,00ch	; 4a78  ..<J..........<.
	defb 000h,000h,000h,012h,03ch,086h,000h,000h,000h,034h,05eh,0a7h,000h,000h,000h,078h	; 4a88  ....<....4^....x
	defb 06fh,06fh,000h,000h,000h,069h,0f7h,0deh,008h,000h,001h,0c2h,07bh,0deh,009h,008h	; 4a98  oo...i......{...
	defb 001h,084h,07bh,0deh,096h,084h,001h,084h,037h,08dh,0d2h,084h,001h,084h,012h,008h	; 4aa8  ..{.....7.......
	defb 00dh,008h,001h,0c2h,000h,000h,000h,000h,001h,0c2h,000h,000h,000h,000h,000h,00ch	; 4ab8  ................
	defb 000h,000h,000h,000h	; 4ac8

; ----------------------------------------------------------------------
; DATOS dibujo_4ACC: Un dibujo de 24 por 19 puntos, con su mascara
;   0x4acc..0x4b40  (116 bytes)
DATA_dibujo_4ACC:
	defb 006h,013h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 4acc  ................
	defb 01eh,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h,000h,000h,03ch,04ah,000h,000h	; 4adc  ......K.....<J..
	defb 000h,000h,016h,0c2h,000h,000h,000h,000h,03ch,00ch,000h,000h,000h,001h,0b4h,086h	; 4aec  ........<.......
	defb 000h,000h,000h,012h,096h,0a7h,000h,000h,000h,012h,0a7h,06fh,000h,000h,000h,012h	; 4afc  ...........o....
	defb 07bh,0ceh,000h,000h,000h,034h,07bh,0ceh,000h,000h,000h,034h,07bh,0ceh,000h,000h	; 4b0c  {....4{....4{...
	defb 000h,025h,03fh,0adh,000h,000h,000h,025h,012h,00bh,000h,000h,000h,025h,000h,003h	; 4b1c  .%?....%.....%..
	defb 000h,000h,000h,034h,008h,012h,008h,000h,000h,034h,008h,012h,008h,000h,000h,003h	; 4b2c  ...4.....4......
	defb 000h,001h,000h,000h	; 4b3c

; ----------------------------------------------------------------------
; DATOS dibujo_4B40: Un dibujo de 24 por 16 puntos, con su mascara
;   0x4b40..0x4ba2  (98 bytes)
DATA_dibujo_4B40:
	defb 006h,010h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h	; 4b40  ................
	defb 00fh,00eh,000h,000h,000h,000h,01eh,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h	; 4b50  ............K...
	defb 000h,000h,03ch,04ah,000h,000h,000h,000h,016h,0c2h,000h,000h,000h,001h,03ch,00ch	; 4b60  ..<J..........<.
	defb 000h,000h,000h,012h,03ch,086h,000h,000h,000h,034h,05eh,0a7h,000h,000h,000h,034h	; 4b70  ....<....4^....4
	defb 06fh,06fh,000h,000h,000h,012h,0b7h,0ceh,000h,000h,000h,012h,0b7h,00eh,000h,000h	; 4b80  oo..............
	defb 000h,001h,0c3h,069h,000h,000h,000h,001h,0f0h,069h,000h,000h,000h,000h,00fh,00eh	; 4b90  ...i.....i......
	defb 000h,000h	; 4ba0

; ----------------------------------------------------------------------
; DATOS dibujo_4BA2: Un dibujo de 24 por 19 puntos, con su mascara
;   0x4ba2..0x4c16  (116 bytes)
DATA_dibujo_4BA2:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h	; 4ba2  ................
	defb 00fh,00eh,000h,000h,000h,000h,01eh,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h	; 4bb2  ............K...
	defb 000h,000h,03ch,04ah,000h,000h,000h,000h,016h,0c2h,000h,000h,000h,001h,03ch,00ch	; 4bc2  ..<J..........<.
	defb 000h,000h,000h,012h,03ch,086h,000h,000h,000h,034h,05eh,0a7h,000h,000h,000h,078h	; 4bd2  ....<....4^....x
	defb 06fh,06fh,000h,000h,000h,069h,0f7h,0deh,008h,000h,001h,0c2h,07bh,0deh,009h,00ch	; 4be2  oo...i......{...
	defb 001h,084h,07bh,0deh,096h,0c2h,001h,084h,037h,08dh,0c3h,00ch,001h,084h,012h,008h	; 4bf2  ..{.....7.......
	defb 00ch,000h,001h,0c2h,000h,000h,000h,000h,001h,0c2h,000h,000h,000h,000h,000h,00ch	; 4c02  ................
	defb 000h,000h,000h,000h	; 4c12

; ----------------------------------------------------------------------
; DATOS dibujo_4C16: Un dibujo de 24 por 19 puntos, con su mascara
;   0x4c16..0x4c8a  (116 bytes)
DATA_dibujo_4C16:
	defb 006h,013h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 4c16  ................
	defb 01eh,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h,000h,000h,03ch,04ah,000h,000h	; 4c26  ......K.....<J..
	defb 000h,000h,016h,0c2h,000h,000h,000h,000h,03ch,00ch,000h,000h,000h,001h,0b4h,086h	; 4c36  ........<.......
	defb 000h,000h,000h,012h,096h,0a7h,000h,000h,000h,012h,0a7h,06fh,000h,000h,000h,012h	; 4c46  ...........o....
	defb 07bh,0ceh,000h,000h,000h,034h,07bh,0ceh,000h,000h,000h,034h,07bh,0cfh,000h,000h	; 4c56  {....4{....4{...
	defb 000h,025h,037h,0bch,00eh,000h,000h,025h,012h,01ah,0e1h,000h,000h,025h,000h,001h	; 4c66  .%7....%.....%..
	defb 096h,008h,000h,034h,008h,000h,009h,000h,000h,034h,008h,000h,000h,000h,000h,003h	; 4c76  ...4.....4......
	defb 000h,000h,000h,000h	; 4c86

; ----------------------------------------------------------------------
; DATOS dibujo_4C8A: Un dibujo de 24 por 20 puntos, con su mascara
;   0x4c8a..0x4d04  (122 bytes)
DATA_dibujo_4C8A:
	defb 006h,014h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h	; 4c8a  ................
	defb 00fh,00eh,000h,000h,000h,000h,01eh,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h	; 4c9a  ............K...
	defb 000h,000h,03ch,04ah,000h,000h,000h,000h,016h,0c2h,000h,000h,000h,001h,03ch,00ch	; 4caa  ..<J..........<.
	defb 000h,000h,000h,012h,03ch,086h,000h,000h,000h,034h,05eh,0a7h,000h,000h,000h,034h	; 4cba  ....<....4^....4
	defb 06fh,06fh,000h,000h,000h,012h,0b7h,0deh,000h,000h,000h,012h,0b7h,00eh,000h,000h	; 4cca  oo..............
	defb 000h,001h,0c3h,069h,000h,000h,000h,001h,0f0h,069h,000h,000h,000h,000h,00fh,00fh	; 4cda  ...i.....i......
	defb 008h,000h,000h,000h,000h,012h,086h,000h,000h,000h,000h,001h,0e1h,000h,000h,000h	; 4cea  ................
	defb 000h,001h,096h,008h,000h,000h,000h,000h,009h,000h	; 4cfa  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_4D04: Un dibujo de 24 por 17 puntos, con su mascara
;   0x4d04..0x4d6c  (104 bytes)
DATA_dibujo_4D04:
	defb 006h,011h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 4d04  ................
	defb 01eh,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h,000h,000h,03ch,04ah,000h,000h	; 4d14  ......K.....<J..
	defb 000h,000h,016h,0c2h,000h,000h,000h,000h,03ch,00ch,000h,000h,000h,001h,0b4h,086h	; 4d24  ........<.......
	defb 000h,000h,000h,012h,096h,0a7h,000h,000h,000h,012h,0a7h,00fh,008h,000h,000h,012h	; 4d34  ................
	defb 07bh,0bch,085h,000h,000h,034h,07bh,05ah,0d2h,008h,000h,034h,00fh,03ch,0e1h,084h	; 4d44  {....4{Z...4.<..
	defb 000h,012h,0f0h,0d2h,0e1h,084h,000h,001h,01eh,0b4h,0c3h,008h,000h,000h,001h,05ah	; 4d54  ...............Z
	defb 084h,000h,000h,000h,000h,007h,008h,000h	; 4d64  ........

; ----------------------------------------------------------------------
; DATOS dibujo_4D6C: Un dibujo de 24 por 17 puntos, con su mascara
;   0x4d6c..0x4dd4  (104 bytes)
DATA_dibujo_4D6C:
	defb 006h,011h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 4d6c  ................
	defb 01eh,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h,000h,000h,03ch,04ah,000h,000h	; 4d7c  ......K.....<J..
	defb 000h,000h,016h,0c2h,000h,000h,000h,000h,03ch,00ch,000h,000h,000h,001h,0b4h,086h	; 4d8c  ........<.......
	defb 000h,000h,000h,012h,096h,0a7h,000h,000h,000h,012h,0c3h,06fh,000h,000h,000h,001h	; 4d9c  ...........o....
	defb 0e1h,0deh,008h,000h,000h,001h,078h,05eh,084h,000h,000h,001h,0bch,087h,0c2h,000h	; 4dac  ......x^........
	defb 000h,000h,01eh,0c3h,02dh,00ch,000h,000h,001h,03ch,0d2h,0c2h,000h,000h,000h,012h	; 4dbc  ....-....<......
	defb 085h,084h,000h,000h,000h,001h,008h,008h	; 4dcc  ........

; ----------------------------------------------------------------------
; DATOS dibujo_4DD4: Un dibujo de 24 por 19 puntos, con su mascara
;   0x4dd4..0x4e48  (116 bytes)
DATA_dibujo_4DD4:
	defb 006h,013h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 4dd4  ................
	defb 01eh,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h,000h,000h,03ch,04ah,000h,000h	; 4de4  ......K.....<J..
	defb 000h,000h,016h,0c2h,000h,000h,000h,000h,03ch,00ch,000h,000h,000h,001h,0b4h,086h	; 4df4  ........<.......
	defb 000h,000h,000h,012h,096h,0a7h,000h,000h,000h,012h,0a7h,06fh,000h,000h,000h,012h	; 4e04  ...........o....
	defb 07bh,0ceh,000h,000h,000h,034h,07bh,0ceh,000h,000h,000h,034h,07bh,0cfh,000h,000h	; 4e14  {....4{....4{...
	defb 000h,025h,037h,0bch,00fh,000h,000h,025h,012h,00bh,0f0h,008h,000h,025h,000h,000h	; 4e24  .%7....%.....%..
	defb 02dh,084h,000h,034h,008h,000h,002h,000h,000h,034h,008h,000h,000h,000h,000h,003h	; 4e34  -..4.....4......
	defb 000h,000h,000h,000h	; 4e44

; ----------------------------------------------------------------------
; DATOS dibujo_4E48: Un dibujo de 24 por 20 puntos, con su mascara
;   0x4e48..0x4ec2  (122 bytes)
DATA_dibujo_4E48:
	defb 006h,014h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 4e48  ................
	defb 01eh,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h,000h,000h,03ch,04ah,000h,000h	; 4e58  ......K.....<J..
	defb 000h,000h,016h,0c2h,000h,000h,000h,000h,03ch,00ch,000h,000h,000h,001h,0b4h,086h	; 4e68  ........<.......
	defb 000h,000h,000h,012h,096h,0a7h,000h,000h,000h,012h,0a7h,06fh,000h,000h,000h,012h	; 4e78  ...........o....
	defb 07bh,0ceh,000h,000h,000h,034h,07bh,0ceh,000h,000h,000h,034h,07bh,0ceh,000h,000h	; 4e88  {....4{....4{...
	defb 000h,025h,037h,08ch,000h,000h,000h,025h,012h,009h,000h,000h,000h,025h,000h,012h	; 4e98  .%7....%.....%..
	defb 008h,000h,000h,034h,008h,012h,084h,000h,000h,034h,008h,001h,0c2h,000h,000h,003h	; 4ea8  ...4.....4......
	defb 000h,001h,0a5h,000h,000h,000h,000h,000h,00ah,000h	; 4eb8  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_4EC2: Un dibujo de 24 por 18 puntos, con su mascara
;   0x4ec2..0x4f30  (110 bytes)
DATA_dibujo_4EC2:
	defb 006h,012h,000h,000h,000h,004h,000h,000h,000h,000h,025h,04ah,000h,000h,000h,000h	; 4ec2  ..........%J....
	defb 07fh,0cah,000h,000h,000h,000h,07fh,0edh,000h,000h,000h,000h,06fh,0ceh,000h,000h	; 4ed2  ............o...
	defb 000h,000h,01eh,02dh,000h,000h,000h,000h,069h,0e1h,000h,000h,000h,000h,069h,078h	; 4ee2  ...-....i.....ix
	defb 008h,000h,000h,006h,02dh,078h,008h,000h,000h,04fh,0a5h,034h,084h,000h,000h,04fh	; 4ef2  ....-x...O.4...O
	defb 0c2h,012h,008h,000h,001h,08eh,00ch,034h,008h,000h,011h,00ch,000h,034h,008h,000h	; 4f02  .......4.....4..
	defb 001h,008h,000h,016h,008h,000h,000h,000h,000h,013h,00eh,000h,000h,000h,000h,003h	; 4f12  ................
	defb 00eh,000h,000h,000h,000h,003h,08ch,000h,000h,000h,000h,003h,008h,000h	; 4f22  ..............

; ----------------------------------------------------------------------
; DATOS dibujo_4F30: Un dibujo de 24 por 18 puntos, con su mascara
;   0x4f30..0x4f9e  (110 bytes)
DATA_dibujo_4F30:
	defb 006h,012h,000h,000h,025h,00ch,000h,000h,000h,000h,07fh,0cah,000h,000h,000h,000h	; 4f30  ....%...........
	defb 07fh,0edh,000h,000h,000h,000h,06fh,0ceh,000h,000h,000h,000h,00fh,02dh,000h,000h	; 4f40  ......o......-..
	defb 000h,000h,069h,0e1h,000h,000h,000h,000h,069h,0e1h,000h,000h,000h,000h,069h,0e1h	; 4f50  ..i.....i.....i.
	defb 000h,000h,000h,000h,069h,0e1h,000h,000h,000h,000h,025h,069h,000h,000h,000h,000h	; 4f60  ....i.....%i....
	defb 025h,069h,000h,000h,000h,000h,069h,0c2h,000h,000h,000h,000h,069h,0c2h,000h,000h	; 4f70  %i....i.....i...
	defb 000h,000h,025h,04ah,000h,000h,000h,000h,027h,04fh,008h,000h,000h,000h,007h,00fh	; 4f80  ..%J....'O......
	defb 008h,000h,000h,000h,007h,02fh,000h,000h,000h,000h,007h,00eh,000h,000h	; 4f90  ...../........

; ----------------------------------------------------------------------
; DATOS dibujo_4F9E: Un dibujo de 24 por 18 puntos, con su mascara
;   0x4f9e..0x500c  (110 bytes)
DATA_dibujo_4F9E:
	defb 006h,012h,000h,000h,000h,004h,000h,000h,000h,000h,025h,04ah,000h,000h,000h,000h	; 4f9e  ..........%J....
	defb 07fh,0cah,000h,000h,000h,000h,07fh,0edh,000h,000h,000h,000h,06fh,0ceh,000h,000h	; 4fae  ............o...
	defb 000h,000h,00fh,02dh,000h,000h,000h,000h,025h,0e1h,000h,000h,000h,000h,003h,078h	; 4fbe  ...-....%......x
	defb 008h,000h,000h,000h,001h,03ch,008h,000h,000h,000h,00dh,0d2h,008h,000h,000h,001h	; 4fce  .....<..........
	defb 09fh,0e1h,008h,000h,000h,001h,08fh,00fh,008h,000h,000h,013h,00ch,034h,008h,000h	; 4fde  .............4..
	defb 000h,023h,008h,003h,008h,000h,000h,003h,000h,013h,00eh,000h,000h,000h,000h,003h	; 4fee  .#..............
	defb 00eh,000h,000h,000h,000h,003h,08ch,000h,000h,000h,000h,003h,008h,000h	; 4ffe  ..............

; ----------------------------------------------------------------------
; DATOS dibujo_500C: Un dibujo de 24 por 19 puntos, con su mascara
;   0x500c..0x5080  (116 bytes)
DATA_dibujo_500C:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h	; 500c  ................
	defb 00fh,00eh,000h,000h,000h,000h,00fh,04ah,000h,000h,000h,000h,00fh,00ch,000h,000h	; 501c  .......J........
	defb 000h,000h,00fh,04ah,000h,000h,000h,000h,007h,0c2h,000h,000h,000h,000h,007h,00ch	; 502c  ...J............
	defb 000h,000h,000h,000h,078h,00eh,000h,000h,000h,001h,08fh,069h,000h,000h,000h,001h	; 503c  ....x......i....
	defb 0efh,0e1h,000h,000h,000h,001h,0deh,0c2h,000h,000h,000h,001h,0bch,00fh,000h,000h	; 504c  ................
	defb 000h,000h,03ch,05eh,008h,000h,000h,000h,02dh,09eh,084h,000h,000h,000h,034h,009h	; 505c  ..<^....-.....4.
	defb 008h,000h,000h,000h,034h,084h,000h,000h,000h,000h,012h,084h,000h,000h,000h,000h	; 506c  ....4...........
	defb 001h,008h,000h,000h	; 507c

; ----------------------------------------------------------------------
; DATOS dibujo_5080: Un dibujo de 24 por 20 puntos, con su mascara
;   0x5080..0x50fa  (122 bytes)
DATA_dibujo_5080:
	defb 006h,014h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 5080  ................
	defb 00fh,04ah,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,04ah,000h,000h	; 5090  .J...........J..
	defb 000h,000h,007h,0c2h,000h,000h,000h,001h,00fh,00ch,000h,000h,000h,012h,078h,04eh	; 50a0  ..............xN
	defb 000h,000h,000h,025h,08fh,0adh,000h,000h,000h,025h,0ffh,0bch,008h,000h,000h,025h	; 50b0  ...%.....%.....%
	defb 0ffh,0bch,008h,000h,000h,025h,0ffh,0adh,000h,000h,000h,025h,07fh,0a5h,000h,000h	; 50c0  .....%.....%....
	defb 000h,025h,07fh,0a5h,000h,000h,000h,003h,02dh,01eh,008h,000h,000h,012h,000h,012h	; 50d0  .%......-.......
	defb 008h,000h,000h,012h,000h,012h,008h,000h,000h,012h,000h,001h,084h,000h,000h,001h	; 50e0  ................
	defb 000h,001h,084h,000h,000h,000h,000h,001h,008h,000h	; 50f0  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_50FA: Un dibujo de 24 por 19 puntos, con su mascara
;   0x50fa..0x516e  (116 bytes)
DATA_dibujo_50FA:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h	; 50fa  ................
	defb 00fh,00eh,000h,000h,000h,000h,00fh,04ah,000h,000h,000h,000h,00fh,00ch,000h,000h	; 510a  .......J........
	defb 000h,000h,00fh,04ah,000h,000h,000h,000h,007h,0c2h,000h,000h,000h,001h,00fh,00ch	; 511a  ...J............
	defb 000h,000h,000h,012h,078h,04eh,000h,000h,000h,025h,08fh,0adh,000h,000h,000h,069h	; 512a  ....xN...%.....i
	defb 0ffh,0adh,000h,000h,000h,069h,0ffh,0dah,008h,000h,001h,0c3h,0ffh,0dah,009h,008h	; 513a  .....i..........
	defb 001h,084h,07fh,0dah,096h,084h,001h,084h,07fh,085h,0d2h,084h,001h,084h,025h,008h	; 514a  ..............%.
	defb 00dh,008h,001h,0c2h,000h,000h,000h,000h,001h,0c2h,000h,000h,000h,000h,000h,00ch	; 515a  ................
	defb 000h,000h,000h,000h	; 516a

; ----------------------------------------------------------------------
; DATOS dibujo_516E: Un dibujo de 24 por 19 puntos, con su mascara
;   0x516e..0x51e2  (116 bytes)
DATA_dibujo_516E:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h	; 516e  ................
	defb 00fh,00eh,000h,000h,000h,000h,00fh,04ah,000h,000h,000h,000h,00fh,00ch,000h,000h	; 517e  .......J........
	defb 000h,000h,00fh,04ah,000h,000h,000h,000h,007h,0c2h,000h,000h,000h,000h,007h,00ch	; 518e  ...J............
	defb 000h,000h,000h,000h,078h,00eh,000h,000h,000h,001h,08fh,069h,000h,000h,000h,001h	; 519e  ....x......i....
	defb 0efh,0e1h,000h,000h,000h,001h,0deh,0c2h,00ch,000h,000h,001h,0bch,00fh,0c2h,000h	; 51ae  ................
	defb 000h,000h,03ch,05eh,0a4h,000h,000h,000h,02dh,09eh,0c2h,000h,000h,000h,034h,009h	; 51be  ..<^....-.....4.
	defb 00ch,000h,000h,000h,012h,084h,000h,000h,000h,000h,012h,084h,000h,000h,000h,000h	; 51ce  ................
	defb 001h,008h,000h,000h	; 51de

; ----------------------------------------------------------------------
; DATOS dibujo_51E2: Un dibujo de 24 por 20 puntos, con su mascara
;   0x51e2..0x525c  (122 bytes)
DATA_dibujo_51E2:
	defb 006h,014h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 51e2  ................
	defb 00fh,04ah,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,04ah,000h,000h	; 51f2  .J...........J..
	defb 000h,000h,007h,0c2h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,001h,078h,04eh	; 5202  ..............xN
	defb 000h,000h,000h,001h,08fh,0adh,000h,000h,000h,001h,0ffh,0bch,008h,000h,000h,001h	; 5212  ................
	defb 0ffh,0bch,008h,000h,000h,001h,0ffh,0adh,000h,000h,000h,000h,07fh,0a5h,00eh,000h	; 5222  ................
	defb 000h,000h,07fh,0a5h,0c3h,000h,000h,000h,025h,01eh,03ch,008h,000h,000h,000h,012h	; 5232  ........%.<.....
	defb 00bh,000h,000h,000h,000h,012h,008h,000h,000h,000h,000h,001h,084h,000h,000h,000h	; 5242  ................
	defb 000h,001h,084h,000h,000h,000h,000h,001h,008h,000h	; 5252  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_525C: Un dibujo de 24 por 19 puntos, con su mascara
;   0x525c..0x52d0  (116 bytes)
DATA_dibujo_525C:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00ch,000h,000h,000h,000h	; 525c  ................
	defb 00fh,00eh,000h,000h,000h,000h,00fh,04ah,000h,000h,000h,000h,00fh,00ch,000h,000h	; 526c  .......J........
	defb 000h,000h,00fh,04ah,000h,000h,000h,000h,007h,0c2h,000h,000h,000h,000h,00fh,00ch	; 527c  ...J............
	defb 000h,000h,000h,001h,078h,04eh,000h,000h,000h,001h,08fh,0adh,000h,000h,000h,001h	; 528c  ....xN..........
	defb 0ffh,0adh,000h,000h,000h,001h,0ffh,0deh,008h,000h,000h,001h,0ffh,0dah,009h,008h	; 529c  ................
	defb 000h,000h,07fh,0dah,096h,084h,000h,000h,07fh,087h,0d2h,084h,000h,000h,025h,02dh	; 52ac  ..............%-
	defb 00dh,008h,000h,000h,000h,034h,008h,000h,000h,000h,000h,025h,084h,000h,000h,000h	; 52bc  .....4.....%....
	defb 000h,002h,008h,000h	; 52cc

; ----------------------------------------------------------------------
; DATOS dibujo_52D0: Un dibujo de 24 por 16 puntos, con su mascara
;   0x52d0..0x5332  (98 bytes)
DATA_dibujo_52D0:
	defb 006h,010h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 52d0  ................
	defb 00fh,04ah,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,04ah,000h,000h	; 52e0  .J...........J..
	defb 000h,000h,007h,0c2h,000h,000h,000h,001h,00fh,00ch,000h,000h,000h,012h,078h,04eh	; 52f0  ..............xN
	defb 007h,000h,000h,025h,08fh,0adh,078h,008h,000h,025h,0ffh,0bch,05ah,084h,000h,025h	; 5300  ...%..x..%..Z..%
	defb 0ffh,0bch,02dh,084h,000h,025h,0ffh,0bch,078h,00ch,000h,025h,07fh,0a5h,0c3h,008h	; 5310  ..-..%..x..%....
	defb 000h,025h,07fh,0b4h,087h,000h,000h,002h,025h,01eh,008h,000h,000h,000h,000h,001h	; 5320  .%......%.......
	defb 000h,000h	; 5330

; ----------------------------------------------------------------------
; DATOS dibujo_5332: Un dibujo de 24 por 15 puntos, con su mascara
;   0x5332..0x538e  (92 bytes)
DATA_dibujo_5332:
	defb 006h,00fh,000h,000h,007h,00ch,001h,008h,000h,000h,00fh,00eh,012h,084h,000h,000h	; 5332  ................
	defb 00fh,04ah,016h,00eh,000h,000h,00fh,00ch,069h,069h,000h,000h,00fh,04bh,0c3h,069h	; 5342  .J......ii...K.i
	defb 000h,000h,007h,0d2h,01eh,086h,000h,000h,00fh,00fh,078h,008h,000h,001h,078h,01eh	; 5352  ..........x...x.
	defb 0e1h,000h,000h,001h,08fh,078h,086h,000h,000h,001h,0ffh,069h,008h,000h,000h,001h	; 5362  .....x.....i....
	defb 0ffh,08fh,000h,000h,000h,001h,0ffh,0ebh,000h,000h,000h,000h,07fh,0ebh,000h,000h	; 5372  ................
	defb 000h,000h,07fh,0c6h,000h,000h,000h,000h,025h,00ch,000h,000h	; 5382  ........%...

; ----------------------------------------------------------------------
; DATOS dibujo_538E: Un dibujo de 24 por 20 puntos, con su mascara
;   0x538e..0x5408  (122 bytes)
DATA_dibujo_538E:
	defb 006h,014h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 538e  ................
	defb 00fh,04ah,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,04ah,000h,000h	; 539e  .J...........J..
	defb 000h,000h,007h,0c2h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,001h,078h,04eh	; 53ae  ..............xN
	defb 000h,000h,000h,001h,08fh,0adh,000h,000h,000h,001h,0ffh,0bch,008h,000h,000h,001h	; 53be  ................
	defb 0ffh,0bch,00fh,000h,000h,001h,0ffh,0adh,0f0h,008h,000h,000h,07fh,0a5h,02dh,084h	; 53ce  ..............-.
	defb 000h,000h,07fh,0a5h,003h,008h,000h,000h,025h,01eh,008h,000h,000h,000h,000h,012h	; 53de  ........%.......
	defb 008h,000h,000h,000h,000h,012h,008h,000h,000h,000h,000h,001h,084h,000h,000h,000h	; 53ee  ................
	defb 000h,001h,084h,000h,000h,000h,000h,001h,008h,000h	; 53fe  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_5408: Un dibujo de 24 por 20 puntos, con su mascara
;   0x5408..0x5482  (122 bytes)
DATA_dibujo_5408:
	defb 006h,014h,000h,000h,007h,00ch,000h,000h,000h,000h,00fh,00eh,000h,000h,000h,000h	; 5408  ................
	defb 00fh,04ah,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,04ah,000h,000h	; 5418  .J...........J..
	defb 000h,000h,007h,0c2h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,001h,078h,04eh	; 5428  ..............xN
	defb 000h,000h,000h,001h,08fh,0adh,000h,000h,000h,001h,0ffh,0bch,008h,000h,000h,001h	; 5438  ................
	defb 0ffh,0bch,008h,000h,000h,001h,0ffh,0adh,000h,000h,000h,000h,07fh,0a5h,000h,000h	; 5448  ................
	defb 000h,000h,07fh,0a5h,000h,000h,000h,000h,025h,01eh,00ch,000h,000h,000h,000h,012h	; 5458  ........%.......
	defb 04bh,000h,000h,000h,000h,012h,03ch,008h,000h,000h,000h,001h,087h,084h,000h,000h	; 5468  K.....<.........
	defb 000h,001h,084h,008h,000h,000h,000h,001h,008h,000h	; 5478  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_5482: Un dibujo de 24 por 17 puntos, con su mascara
;   0x5482..0x54ea  (104 bytes)
DATA_dibujo_5482:
	defb 006h,011h,000h,000h,008h,004h,000h,000h,000h,001h,0a5h,0c6h,000h,000h,000h,001h	; 5482  ................
	defb 0f7h,0ceh,000h,000h,000h,001h,0f7h,0ceh,000h,000h,000h,001h,0c7h,0ceh,000h,000h	; 5492  ................
	defb 000h,000h,00fh,00ch,000h,000h,000h,001h,0e1h,0c2h,000h,000h,000h,001h,0e1h,0c2h	; 54a2  ................
	defb 000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h,001h,087h,084h,000h,000h,000h,000h	; 54b2  ................
	defb 04fh,0c2h,000h,000h,000h,001h,06dh,0c2h,000h,000h,000h,001h,02fh,08ch,000h,000h	; 54c2  O.....m...../...
	defb 000h,001h,02fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,005h,04eh	; 54d2  ../............N
	defb 000h,000h,000h,000h,001h,00eh,000h,000h	; 54e2  ........

; ----------------------------------------------------------------------
; DATOS dibujo_54EA: Un dibujo de 24 por 17 puntos, con su mascara
;   0x54ea..0x5552  (104 bytes)
DATA_dibujo_54EA:
	defb 006h,011h,000h,000h,008h,004h,000h,000h,000h,001h,0cbh,0c6h,000h,000h,000h,001h	; 54ea  ................
	defb 0ffh,0ceh,000h,000h,000h,001h,0ffh,0ceh,000h,000h,000h,001h,0cfh,0ceh,000h,000h	; 54fa  ................
	defb 000h,000h,00fh,00ch,000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h,001h,0c3h,0c2h	; 550a  ................
	defb 000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h,000h,001h	; 551a  ..........K.....
	defb 0c3h,0c2h,000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h	; 552a  ............K...
	defb 000h,000h,04fh,08ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,001h,08fh,04eh	; 553a  ..O............N
	defb 000h,000h,000h,001h,00fh,00eh,000h,000h	; 554a  ........

; ----------------------------------------------------------------------
; DATOS dibujo_5552: Un dibujo de 24 por 17 puntos, con su mascara
;   0x5552..0x55ba  (104 bytes)
DATA_dibujo_5552:
	defb 006h,011h,000h,000h,008h,004h,000h,000h,000h,001h,0dah,04ah,000h,000h,000h,001h	; 5552  ...........J....
	defb 0ffh,0cah,000h,000h,000h,001h,0ffh,0cah,000h,000h,000h,001h,0cfh,0cah,000h,000h	; 5562  ................
	defb 000h,000h,00fh,00ch,000h,000h,000h,001h,0d2h,0c2h,000h,000h,000h,001h,0d2h,0c2h	; 5572  ................
	defb 000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h,000h,04bh,04ah,000h,000h,000h,001h	; 5582  ..........KJ....
	defb 0c3h,08ch,000h,000h,000h,001h,0d2h,08eh,000h,000h,000h,000h,05fh,00eh,000h,000h	; 5592  ............_...
	defb 000h,000h,01fh,00eh,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,001h,08eh,008h	; 55a2  ................
	defb 000h,000h,000h,001h,00eh,000h,000h,000h	; 55b2  ........

; ----------------------------------------------------------------------
; DATOS dibujo_55BA: Un dibujo de 24 por 19 puntos, con su mascara
;   0x55ba..0x562e  (116 bytes)
DATA_dibujo_55BA:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h	; 55ba  ................
	defb 00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h	; 55ca  ................
	defb 000h,000h,00fh,00ch,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h,03ch,086h	; 55da  ..............<.
	defb 000h,000h,000h,001h,04fh,02dh,000h,000h,000h,016h,0b7h,0deh,008h,000h,000h,05ah	; 55ea  ....O-.........Z
	defb 0b6h,05eh,084h,000h,001h,0b4h,07eh,04fh,084h,000h,000h,078h,07eh,04fh,0c2h,000h	; 55fa  .^....~O...x~O..
	defb 000h,069h,0f7h,0ceh,04ah,000h,000h,006h,06bh,08ch,04ah,000h,000h,000h,052h,008h	; 560a  .i..J...k.J...R.
	defb 04ah,000h,000h,000h,000h,001h,0c2h,000h,000h,000h,000h,001h,0c2h,000h,000h,000h	; 561a  J...............
	defb 000h,000h,00ch,000h	; 562a

; ----------------------------------------------------------------------
; DATOS dibujo_562E: Un dibujo de 24 por 20 puntos, con su mascara
;   0x562e..0x56a8  (122 bytes)
DATA_dibujo_562E:
	defb 006h,014h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 562e  ................
	defb 00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h	; 563e  ................
	defb 000h,000h,007h,008h,000h,000h,000h,000h,007h,008h,000h,000h,000h,001h,078h,086h	; 564e  ..............x.
	defb 000h,000h,000h,012h,00fh,02dh,000h,000h,000h,025h,0ffh,0deh,008h,000h,000h,025h	; 565e  .....-...%.....%
	defb 0deh,0deh,008h,000h,000h,025h,0deh,0deh,008h,000h,000h,025h,0ffh,0deh,008h,000h	; 566e  .....%.....%....
	defb 000h,025h,07fh,09eh,008h,000h,000h,025h,04fh,09eh,008h,000h,000h,025h,052h,01ah	; 567e  .%.....%O....%R.
	defb 008h,000h,000h,025h,000h,012h,008h,000h,000h,069h,000h,012h,084h,000h,000h,04ah	; 568e  ...%.....i.....J
	defb 000h,001h,084h,000h,000h,004h,000h,000h,008h,000h	; 569e  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_56A8: Un dibujo de 24 por 19 puntos, con su mascara
;   0x56a8..0x571c  (116 bytes)
DATA_dibujo_56A8:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h	; 56a8  ................
	defb 00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h	; 56b8  ................
	defb 000h,000h,00fh,00ch,000h,000h,000h,000h,007h,008h,000h,000h,000h,001h,078h,00ch	; 56c8  ..............x.
	defb 000h,000h,000h,012h,00fh,08eh,000h,000h,000h,025h,0ffh,069h,008h,000h,000h,069h	; 56d8  .........%.i...i
	defb 0bdh,069h,084h,000h,000h,04bh,0bdh,0bch,04ah,000h,001h,0c3h,0bdh,0bch,084h,000h	; 56e8  .i...K..J.......
	defb 001h,085h,0ffh,0dah,084h,000h,001h,084h,05fh,085h,008h,000h,001h,084h,025h,080h	; 56f8  ........_.....%.
	defb 000h,000h,001h,0c2h,000h,000h,000h,000h,001h,0c2h,000h,000h,000h,000h,000h,00ch	; 5708  ................
	defb 000h,000h,000h,000h	; 5718

; ----------------------------------------------------------------------
; DATOS dibujo_571C: Un dibujo de 24 por 20 puntos, con su mascara
;   0x571c..0x5796  (122 bytes)
DATA_dibujo_571C:
	defb 006h,014h,000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h	; 571c  ................
	defb 00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h	; 572c  ................
	defb 000h,000h,00fh,00ch,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00eh	; 573c  ................
	defb 000h,000h,000h,001h,0b4h,0a5h,000h,000h,000h,012h,087h,05eh,008h,000h,001h,01ah	; 574c  ...........^....
	defb 0b6h,05eh,084h,000h,012h,0b4h,07eh,04fh,084h,000h,025h,078h,07eh,04fh,0c2h,000h	; 575c  .^....~O..%x~O..
	defb 007h,069h,0f7h,0ceh,04ah,000h,034h,00eh,06bh,08ch,04ah,000h,05ah,086h,052h,008h	; 576c  .i..J.4.k.J.Z.R.
	defb 04ah,000h,03ch,0c2h,000h,001h,0c2h,000h,05ah,0c2h,000h,001h,0c2h,000h,034h,084h	; 577c  J.<.....Z.....4.
	defb 000h,000h,00ch,000h,003h,008h,000h,000h,000h,000h	; 578c  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_5796: Un dibujo de 24 por 20 puntos, con su mascara
;   0x5796..0x5810  (122 bytes)
DATA_dibujo_5796:
	defb 006h,014h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 5796  ................
	defb 00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h	; 57a6  ................
	defb 000h,000h,007h,008h,000h,000h,000h,000h,007h,008h,000h,000h,000h,001h,078h,086h	; 57b6  ..............x.
	defb 000h,000h,000h,012h,00fh,02dh,000h,000h,000h,025h,0ffh,0deh,008h,000h,000h,025h	; 57c6  .....-...%.....%
	defb 0deh,0deh,008h,000h,000h,025h,0deh,0deh,008h,000h,000h,069h,0ffh,0deh,008h,000h	; 57d6  .....%.....i....
	defb 003h,069h,07fh,09eh,008h,000h,025h,0e1h,04fh,09eh,008h,000h,069h,04ah,052h,01ah	; 57e6  .i....%.O...iJR.
	defb 008h,000h,006h,004h,000h,012h,008h,000h,000h,000h,000h,012h,084h,000h,000h,000h	; 57f6  ................
	defb 000h,001h,084h,000h,000h,000h,000h,000h,008h,000h	; 5806  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_5810: Un dibujo de 24 por 20 puntos, con su mascara
;   0x5810..0x588a  (122 bytes)
DATA_dibujo_5810:
	defb 006h,014h,000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h	; 5810  ................
	defb 00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h	; 5820  ................
	defb 000h,000h,00fh,00ch,000h,000h,000h,000h,007h,008h,000h,000h,000h,001h,00fh,00ch	; 5830  ................
	defb 000h,000h,000h,012h,078h,04ah,000h,000h,000h,034h,00fh,069h,008h,000h,000h,025h	; 5840  ....xJ...4.i...%
	defb 0bdh,069h,084h,000h,000h,069h,0bdh,0bch,04ah,000h,000h,069h,0bdh,0bch,084h,000h	; 5850  .i...i..J..i....
	defb 000h,04bh,0ffh,0dah,084h,000h,001h,0c2h,05fh,085h,008h,000h,001h,084h,025h,080h	; 5860  .K......_.....%.
	defb 000h,000h,003h,084h,000h,000h,000h,000h,034h,008h,000h,000h,000h,000h,04bh,000h	; 5870  ........4.....K.
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,000h	; 5880  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_588A: Un dibujo de 24 por 16 puntos, con su mascara
;   0x588a..0x58ec  (98 bytes)
DATA_dibujo_588A:
	defb 006h,010h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 588a  ................
	defb 00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h	; 589a  ................
	defb 000h,000h,007h,008h,000h,000h,000h,000h,007h,008h,000h,000h,000h,001h,078h,086h	; 58aa  ..............x.
	defb 000h,000h,000h,012h,00fh,02dh,000h,000h,000h,025h,0ffh,0deh,008h,000h,000h,025h	; 58ba  .....-...%.....%
	defb 0deh,0deh,008h,000h,000h,025h,0deh,0deh,008h,000h,000h,069h,0ffh,0deh,084h,000h	; 58ca  .....%.....i....
	defb 000h,069h,07fh,09eh,084h,000h,000h,025h,04fh,09eh,008h,000h,000h,002h,052h,009h	; 58da  .i.....%O.....R.
	defb 000h,000h	; 58ea

; ----------------------------------------------------------------------
; DATOS dibujo_58EC: Un dibujo de 24 por 16 puntos, con su mascara
;   0x58ec..0x594e  (98 bytes)
DATA_dibujo_58EC:
	defb 006h,010h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 58ec  ................
	defb 00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,002h,00fh,00dh,000h,000h	; 58fc  ................
	defb 000h,025h,007h,01ah,008h,000h,000h,078h,007h,038h,084h,000h,000h,04bh,078h,087h	; 590c  .%.....x.8...Kx.
	defb 084h,000h,000h,034h,00fh,03ch,008h,000h,000h,069h,0ffh,0deh,084h,000h,000h,025h	; 591c  ...4.<...i.....%
	defb 0deh,0deh,008h,000h,000h,003h,0deh,0cfh,000h,000h,000h,001h,0ffh,0ceh,000h,000h	; 592c  ................
	defb 000h,000h,07fh,08ch,000h,000h,000h,000h,04fh,08ch,000h,000h,000h,000h,052h,008h	; 593c  ........O.....R.
	defb 000h,000h	; 594c

; ----------------------------------------------------------------------
; DATOS dibujo_594E: Un dibujo de 24 por 20 puntos, con su mascara
;   0x594e..0x59c8  (122 bytes)
DATA_dibujo_594E:
	defb 006h,014h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 594e  ................
	defb 00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h	; 595e  ................
	defb 000h,000h,007h,008h,000h,000h,000h,000h,007h,008h,000h,000h,000h,001h,078h,086h	; 596e  ..............x.
	defb 000h,000h,000h,012h,00fh,02dh,000h,000h,000h,025h,0ffh,0deh,008h,000h,000h,025h	; 597e  .....-...%.....%
	defb 0deh,0deh,008h,000h,003h,025h,0deh,0deh,008h,000h,034h,069h,0ffh,0deh,008h,000h	; 598e  .....%....4i....
	defb 078h,069h,07fh,09eh,008h,000h,007h,0e1h,04fh,09eh,008h,000h,001h,04ah,052h,01ah	; 599e  xi......O....JR.
	defb 008h,000h,000h,004h,000h,012h,008h,000h,000h,000h,000h,012h,084h,000h,000h,000h	; 59ae  ................
	defb 000h,001h,084h,000h,000h,000h,000h,000h,008h,000h	; 59be  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_59C8: Un dibujo de 24 por 20 puntos, con su mascara
;   0x59c8..0x5a42  (122 bytes)
DATA_dibujo_59C8:
	defb 006h,014h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 59c8  ................
	defb 00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h	; 59d8  ................
	defb 000h,000h,007h,008h,000h,000h,000h,000h,007h,008h,000h,000h,000h,001h,078h,086h	; 59e8  ..............x.
	defb 000h,000h,000h,012h,00fh,02dh,000h,000h,000h,025h,0ffh,0deh,008h,000h,000h,025h	; 59f8  .....-...%.....%
	defb 0deh,0deh,008h,000h,000h,025h,0deh,0deh,008h,000h,000h,025h,0ffh,0deh,008h,000h	; 5a08  .....%.....%....
	defb 000h,069h,07fh,09eh,008h,000h,000h,069h,04fh,09eh,008h,000h,001h,0c2h,052h,01ah	; 5a18  .i.....iO.....R.
	defb 008h,000h,012h,00ch,000h,012h,008h,000h,025h,084h,000h,012h,084h,000h,04bh,008h	; 5a28  ........%.....K.
	defb 000h,001h,084h,000h,004h,000h,000h,000h,008h,000h	; 5a38  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_5A42: Un dibujo de 24 por 32 puntos, con su mascara
;   0x5a42..0x5b04  (194 bytes)
DATA_dibujo_5A42:
	defb 006h,020h,000h,003h,007h,00ah,000h,000h,000h,034h,00fh,02dh,000h,000h,000h,069h	; 5a42  . .......4.-...i
	defb 00fh,03ch,008h,000h,000h,04bh,00fh,01eh,084h,000h,001h,0c3h,00fh,01eh,084h,000h	; 5a52  .<...K..........
	defb 001h,0e1h,007h,01ah,008h,000h,000h,078h,00fh,03ch,008h,000h,000h,034h,078h,0a5h	; 5a62  .......x.<...4x.
	defb 000h,000h,000h,003h,08fh,04fh,000h,000h,000h,001h,0ffh,0ceh,000h,000h,000h,001h	; 5a72  .....O..........
	defb 0deh,0ceh,000h,000h,000h,001h,0deh,0ceh,000h,000h,000h,001h,0ffh,0ceh,000h,000h	; 5a82  ................
	defb 000h,000h,07fh,08ch,000h,000h,000h,000h,04fh,08ch,000h,000h,000h,001h,0cbh,0c6h	; 5a92  ........O.......
	defb 000h,000h,000h,001h,0ffh,0ceh,000h,000h,000h,001h,0ffh,0ceh,000h,000h,000h,001h	; 5aa2  ................
	defb 0cfh,0ceh,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,001h,0c3h,0c2h,000h,000h	; 5ab2  ................
	defb 000h,001h,0c3h,0c2h,000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h,001h,00fh,00ch	; 5ac2  ................
	defb 000h,000h,000h,013h,04bh,0c2h,000h,000h,000h,017h,04bh,084h,000h,000h,000h,007h	; 5ad2  ....K.....K.....
	defb 08fh,04eh,000h,000h,000h,007h,08dh,08eh,000h,000h,000h,003h,009h,08fh,000h,000h	; 5ae2  .N..............
	defb 000h,001h,001h,08fh,000h,000h,000h,000h,000h,00eh,000h,000h,000h,000h,000h,004h	; 5af2  ................
	defb 000h,000h	; 5b02

; ----------------------------------------------------------------------
; DATOS dibujo_5B04: Un dibujo de 24 por 32 puntos, con su mascara
;   0x5b04..0x5bc6  (194 bytes)
DATA_dibujo_5B04:
	defb 006h,020h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 5b04  . ..............
	defb 00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,00fh,00ch,000h,000h	; 5b14  ................
	defb 000h,000h,007h,008h,000h,000h,000h,003h,00fh,00fh,000h,000h,000h,034h,078h,0b4h	; 5b24  .............4x.
	defb 008h,000h,000h,069h,08fh,05eh,084h,000h,001h,0e1h,0ffh,0deh,0c2h,000h,012h,0e1h	; 5b34  ...i.^..........
	defb 0deh,0deh,0c2h,000h,001h,087h,0deh,0cfh,084h,000h,000h,009h,0ffh,0ceh,008h,000h	; 5b44  ................
	defb 000h,000h,07fh,08ch,000h,000h,000h,000h,04fh,08ch,000h,000h,000h,001h,0cbh,0c6h	; 5b54  ........O.......
	defb 000h,000h,000h,001h,0ffh,0ceh,000h,000h,000h,001h,0ffh,0ceh,000h,000h,000h,001h	; 5b64  ................
	defb 0cfh,0ceh,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,001h,0c3h,0c2h,000h,000h	; 5b74  ................
	defb 000h,001h,0c3h,0c2h,000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h,001h,00fh,00ch	; 5b84  ................
	defb 000h,000h,000h,013h,04bh,0c2h,000h,000h,000h,017h,04bh,084h,000h,000h,000h,007h	; 5b94  ....K.....K.....
	defb 08fh,04eh,000h,000h,000h,007h,08dh,08eh,000h,000h,000h,003h,009h,08fh,000h,000h	; 5ba4  .N..............
	defb 000h,001h,001h,08fh,000h,000h,000h,000h,000h,00eh,000h,000h,000h,000h,000h,004h	; 5bb4  ................
	defb 000h,000h	; 5bc4

; ----------------------------------------------------------------------
; DATOS dibujo_5BC6: Un dibujo de 24 por 17 puntos, con su mascara
;   0x5bc6..0x5c2e  (104 bytes)
DATA_dibujo_5BC6:
	defb 006h,011h,000h,000h,008h,004h,000h,000h,000h,001h,0a5h,0c6h,000h,000h,000h,001h	; 5bc6  ................
	defb 0f7h,0ceh,000h,000h,000h,001h,0f7h,0ceh,000h,000h,000h,001h,0c7h,0ceh,000h,000h	; 5bd6  ................
	defb 000h,001h,00fh,00ch,000h,000h,000h,001h,0e1h,0c2h,000h,000h,000h,001h,0e1h,0c2h	; 5be6  ................
	defb 000h,000h,000h,001h,0e1h,0c2h,000h,000h,000h,001h,0c3h,084h,000h,000h,000h,001h	; 5bf6  ................
	defb 00fh,0c2h,000h,000h,000h,001h,00fh,0c2h,000h,000h,000h,000h,00dh,08ch,000h,000h	; 5c06  ................
	defb 000h,000h,001h,00ch,000h,000h,000h,000h,001h,00ch,000h,000h,000h,000h,001h,08eh	; 5c16  ................
	defb 000h,000h,000h,000h,001h,00eh,000h,000h	; 5c26  ........

; ----------------------------------------------------------------------
; DATOS dibujo_5C2E: Un dibujo de 24 por 17 puntos, con su mascara
;   0x5c2e..0x5c96  (104 bytes)
DATA_dibujo_5C2E:
	defb 006h,011h,000h,000h,008h,004h,000h,000h,000h,001h,0cbh,0c6h,000h,000h,000h,001h	; 5c2e  ................
	defb 0ffh,0ceh,000h,000h,000h,001h,0ffh,0ceh,000h,000h,000h,001h,0cfh,0ceh,000h,000h	; 5c3e  ................
	defb 000h,001h,00fh,00eh,000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h,001h,0c3h,0c2h	; 5c4e  ................
	defb 000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h,000h,001h	; 5c5e  ..........K.....
	defb 0c3h,0c2h,000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h,000h,04bh,084h,000h,000h	; 5c6e  ............K...
	defb 000h,000h,04fh,08ch,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,001h,08fh,04eh	; 5c7e  ..O............N
	defb 000h,000h,000h,001h,00fh,00eh,000h,000h	; 5c8e  ........

; ----------------------------------------------------------------------
; DATOS dibujo_5C96: Un dibujo de 24 por 17 puntos, con su mascara
;   0x5c96..0x5cfe  (104 bytes)
DATA_dibujo_5C96:
	defb 006h,011h,000h,000h,008h,004h,000h,000h,000h,001h,0dah,04ah,000h,000h,000h,001h	; 5c96  ...........J....
	defb 0ffh,0cah,000h,000h,000h,001h,0ffh,0cah,000h,000h,000h,001h,0cfh,0cah,000h,000h	; 5ca6  ................
	defb 000h,000h,00fh,00ch,000h,000h,000h,001h,0d2h,0c2h,000h,000h,000h,001h,0d2h,0c2h	; 5cb6  ................
	defb 000h,000h,000h,001h,0d2h,0c2h,000h,000h,000h,000h,04bh,086h,000h,000h,000h,001h	; 5cc6  ..........K.....
	defb 0c3h,00eh,000h,000h,000h,001h,0c3h,00eh,000h,000h,000h,000h,04eh,00ch,000h,000h	; 5cd6  ............N...
	defb 000h,000h,00eh,000h,000h,000h,000h,000h,00eh,000h,000h,000h,000h,001h,04eh,000h	; 5ce6  ..............N.
	defb 000h,000h,000h,001h,00eh,000h,000h,000h	; 5cf6  ........

; ----------------------------------------------------------------------
; DATOS dibujo_5CFE: Un dibujo de 24 por 19 puntos, con su mascara
;   0x5cfe..0x5d72  (116 bytes)
DATA_dibujo_5CFE:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h	; 5cfe  ................
	defb 00fh,00ch,000h,000h,000h,000h,03ch,084h,000h,000h,000h,000h,01eh,00ch,000h,000h	; 5d0e  ......<.........
	defb 000h,000h,069h,084h,000h,000h,000h,000h,05bh,008h,000h,000h,000h,003h,03ch,00fh	; 5d1e  ..i.....[.....<.
	defb 000h,000h,000h,034h,04bh,0b4h,008h,000h,000h,069h,08fh,05eh,084h,000h,000h,069h	; 5d2e  ...4K....i.^...i
	defb 0ffh,0deh,084h,000h,001h,0c3h,0ffh,0cfh,04ah,000h,001h,0c3h,0ffh,0bch,086h,000h	; 5d3e  ........J.......
	defb 012h,085h,0ffh,0deh,0a5h,000h,001h,084h,07fh,08dh,069h,000h,001h,084h,025h,080h	; 5d4e  ..........i...%.
	defb 006h,000h,001h,0c2h,000h,000h,000h,000h,001h,0c2h,000h,000h,000h,000h,000h,00ch	; 5d5e  ................
	defb 000h,000h,000h,000h	; 5d6e

; ----------------------------------------------------------------------
; DATOS dibujo_5D72: Un dibujo de 24 por 18 puntos, con su mascara
;   0x5d72..0x5de0  (110 bytes)
DATA_dibujo_5D72:
	defb 006h,012h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 5d72  ................
	defb 078h,084h,000h,000h,000h,000h,01eh,00ch,000h,000h,000h,000h,04bh,084h,000h,000h	; 5d82  x...........K...
	defb 000h,000h,07bh,084h,000h,000h,000h,003h,03ch,00fh,000h,000h,000h,034h,04bh,0b4h	; 5d92  ..{.....<....4K.
	defb 008h,000h,000h,069h,08fh,05eh,084h,000h,000h,069h,0ffh,0deh,084h,000h,000h,069h	; 5da2  ...i.^...i.....i
	defb 0ffh,0deh,084h,000h,000h,069h,0ffh,0deh,084h,000h,001h,0c3h,0ffh,0cfh,0c2h,000h	; 5db2  .....i..........
	defb 000h,04bh,07fh,08fh,084h,000h,000h,069h,07fh,09eh,084h,000h,000h,034h,05ah,03ch	; 5dc2  .K.....i.....4Z<
	defb 008h,000h,000h,034h,008h,034h,008h,000h,000h,003h,000h,003h,000h,000h	; 5dd2  ...4.4........

; ----------------------------------------------------------------------
; DATOS dibujo_5DE0: Un dibujo de 24 por 19 puntos, con su mascara
;   0x5de0..0x5e54  (116 bytes)
DATA_dibujo_5DE0:
	defb 006h,013h,000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h	; 5de0  ................
	defb 00fh,00ch,000h,000h,000h,000h,078h,00ch,000h,000h,000h,000h,02dh,00ch,000h,000h	; 5df0  ......x.....-...
	defb 000h,000h,05ah,084h,000h,000h,000h,000h,027h,084h,000h,000h,000h,003h,03ch,00fh	; 5e00  ..Z.....'.....<.
	defb 000h,000h,000h,034h,04bh,0b4h,008h,000h,000h,069h,08fh,05eh,084h,000h,000h,069h	; 5e10  ...4K....i.^...i
	defb 0ffh,0deh,084h,000h,001h,087h,0ffh,0cfh,0c2h,000h,001h,078h,07fh,0cfh,0c2h,000h	; 5e20  ...........x....
	defb 012h,069h,0ffh,0ceh,069h,000h,012h,086h,07fh,08ch,04ah,000h,001h,008h,052h,008h	; 5e30  .i..i.....J...R.
	defb 04ah,000h,000h,000h,000h,001h,0c2h,000h,000h,000h,000h,001h,0c2h,000h,000h,000h	; 5e40  J...............
	defb 000h,000h,00ch,000h	; 5e50

; ----------------------------------------------------------------------
; DATOS dibujo_5E54: Un dibujo de 24 por 20 puntos, con su mascara
;   0x5e54..0x5ece  (122 bytes)
DATA_dibujo_5E54:
	defb 006h,014h,000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h	; 5e54  ................
	defb 00fh,00ch,000h,000h,000h,000h,03ch,084h,000h,000h,000h,000h,01eh,00ch,000h,000h	; 5e64  ......<.........
	defb 000h,000h,069h,084h,000h,000h,000h,000h,05bh,008h,000h,000h,000h,003h,03ch,00fh	; 5e74  ..i.....[.....<.
	defb 000h,000h,000h,034h,04bh,0b4h,008h,000h,000h,069h,08fh,05eh,084h,000h,000h,069h	; 5e84  ...4K....i.^...i
	defb 0ffh,0deh,084h,000h,003h,00fh,0ffh,0cfh,04ah,000h,025h,087h,0ffh,0bch,086h,000h	; 5e94  ........J.%.....
	defb 007h,02dh,0ffh,0deh,0a5h,000h,034h,086h,07fh,08dh,069h,000h,05ah,0c2h,052h,008h	; 5ea4  .-....4...i.Z.R.
	defb 00eh,000h,03ch,0c2h,000h,000h,000h,000h,05ah,0c2h,000h,000h,000h,000h,034h,084h	; 5eb4  ..<.....Z.....4.
	defb 000h,000h,000h,000h,003h,008h,000h,000h,000h,000h	; 5ec4  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_5ECE: Un dibujo de 24 por 18 puntos, con su mascara
;   0x5ece..0x5f3c  (110 bytes)
DATA_dibujo_5ECE:
	defb 006h,012h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 5ece  ................
	defb 078h,084h,000h,000h,000h,000h,01eh,00ch,000h,000h,000h,000h,04bh,084h,000h,000h	; 5ede  x...........K...
	defb 000h,000h,07bh,084h,000h,000h,000h,001h,03ch,00eh,000h,000h,000h,012h,04bh,0a5h	; 5eee  ..{.....<.....K.
	defb 000h,000h,000h,025h,08fh,05eh,008h,000h,000h,025h,0ffh,0deh,008h,000h,000h,025h	; 5efe  ...%.^...%.....%
	defb 0ffh,0deh,084h,000h,000h,069h,0ffh,0deh,084h,000h,000h,02dh,0ffh,0cfh,0c2h,000h	; 5f0e  .....i.....-....
	defb 003h,0c2h,07fh,08fh,084h,000h,034h,00ch,07fh,09eh,084h,000h,04bh,084h,052h,03ch	; 5f1e  ......4.....K.R<
	defb 008h,000h,004h,008h,000h,034h,008h,000h,000h,000h,000h,003h,000h,000h	; 5f2e  .....4........

; ----------------------------------------------------------------------
; DATOS dibujo_5F3C: Un dibujo de 24 por 20 puntos, con su mascara
;   0x5f3c..0x5fb6  (122 bytes)
DATA_dibujo_5F3C:
	defb 006h,014h,000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,000h,000h,000h,000h	; 5f3c  ................
	defb 00fh,00ch,000h,000h,000h,000h,078h,00ch,000h,000h,000h,000h,02dh,00ch,000h,000h	; 5f4c  ......x.....-...
	defb 000h,000h,05ah,084h,000h,000h,000h,000h,027h,084h,000h,000h,000h,001h,03ch,00fh	; 5f5c  ..Z.....'.....<.
	defb 000h,000h,000h,012h,04bh,0b4h,008h,000h,000h,025h,08fh,05eh,084h,000h,000h,025h	; 5f6c  ....K....%.^...%
	defb 0ffh,0deh,084h,000h,000h,025h,0ffh,0cfh,0c2h,000h,000h,025h,0ffh,0cfh,0c2h,000h	; 5f7c  .....%.....%....
	defb 000h,034h,07fh,0ceh,069h,000h,000h,034h,07fh,08ch,04ah,000h,000h,069h,052h,008h	; 5f8c  .4..i..4..J..iR.
	defb 04ah,000h,003h,0c2h,000h,001h,0c2h,000h,034h,00ch,000h,001h,0c2h,000h,04bh,084h	; 5f9c  J.......4.....K.
	defb 000h,000h,00ch,000h,004h,008h,000h,000h,000h,000h	; 5fac  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_5FB6: Un dibujo de 24 por 17 puntos, con su mascara
;   0x5fb6..0x601e  (104 bytes)
DATA_dibujo_5FB6:
	defb 006h,011h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 5fb6  ................
	defb 078h,084h,000h,000h,000h,000h,01eh,00ch,000h,000h,000h,000h,04bh,084h,000h,000h	; 5fc6  x...........K...
	defb 000h,000h,07bh,084h,000h,000h,000h,003h,03ch,00fh,000h,000h,000h,025h,04bh,0b4h	; 5fd6  ..{.....<....%K.
	defb 008h,000h,000h,069h,08fh,05eh,084h,000h,000h,069h,0ffh,0deh,084h,000h,001h,0c3h	; 5fe6  ...i.^...i......
	defb 08fh,0deh,0c2h,000h,001h,0b4h,078h,02dh,0c2h,000h,012h,078h,03ch,078h,069h,000h	; 5ff6  ......x-...x<xi.
	defb 012h,078h,078h,078h,069h,000h,012h,087h,0b4h,0a5h,04ah,000h,001h,009h,078h,00eh	; 6006  .xxxi.....J...x.
	defb 004h,000h,000h,000h,00fh,008h,000h,000h	; 6016  ........

; ----------------------------------------------------------------------
; DATOS dibujo_601E: Un dibujo de 24 por 16 puntos, con su mascara
;   0x601e..0x6080  (98 bytes)
DATA_dibujo_601E:
	defb 006h,010h,000h,000h,007h,008h,000h,000h,000h,000h,04bh,084h,000h,000h,000h,001h	; 601e  ..........K.....
	defb 0d2h,0c2h,000h,000h,000h,001h,0d2h,0c2h,000h,000h,000h,001h,00fh,0a4h,000h,000h	; 602e  ................
	defb 000h,012h,00fh,069h,000h,000h,000h,016h,0b4h,069h,008h,000h,000h,05ah,087h,069h	; 603e  ...i.....i...Z.i
	defb 084h,000h,000h,078h,03ch,03ch,084h,000h,000h,025h,0cfh,0deh,008h,000h,000h,013h	; 604e  ...x<<...%......
	defb 0ffh,0efh,000h,000h,000h,001h,0ffh,0ceh,000h,000h,000h,001h,0ffh,0ceh,000h,000h	; 605e  ................
	defb 000h,000h,07fh,08ch,000h,000h,000h,000h,07fh,08ch,000h,000h,000h,000h,052h,008h	; 606e  ..............R.
	defb 000h,000h	; 607e

; ----------------------------------------------------------------------
; DATOS dibujo_6080: Un dibujo de 24 por 18 puntos, con su mascara
;   0x6080..0x60ee  (110 bytes)
DATA_dibujo_6080:
	defb 006h,012h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 6080  ................
	defb 078h,084h,000h,000h,000h,000h,01eh,00ch,000h,000h,000h,000h,04bh,084h,000h,000h	; 6090  x...........K...
	defb 000h,000h,07bh,084h,000h,000h,000h,001h,03ch,00eh,000h,000h,000h,012h,04bh,0a5h	; 60a0  ..{.....<.....K.
	defb 000h,000h,000h,025h,08fh,05eh,008h,000h,000h,069h,0ffh,0deh,008h,000h,001h,0e1h	; 60b0  ...%.^...i......
	defb 0ffh,0deh,084h,000h,007h,04bh,0ffh,0deh,084h,000h,05ah,00fh,0ffh,0cfh,0c2h,000h	; 60c0  .....K....Z.....
	defb 007h,04ah,07fh,08fh,084h,000h,000h,004h,07fh,09eh,084h,000h,000h,000h,025h,0b4h	; 60d0  .J............%.
	defb 008h,000h,000h,000h,000h,034h,008h,000h,000h,000h,000h,003h,000h,000h	; 60e0  .....4........

; ----------------------------------------------------------------------
; DATOS dibujo_60EE: Un dibujo de 24 por 20 puntos, con su mascara
;   0x60ee..0x6168  (122 bytes)
DATA_dibujo_60EE:
	defb 006h,014h,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 60ee  ................
	defb 078h,084h,000h,000h,000h,000h,01eh,00ch,000h,000h,000h,000h,04bh,084h,000h,000h	; 60fe  x...........K...
	defb 000h,000h,07bh,084h,000h,000h,000h,001h,03ch,00eh,000h,000h,000h,012h,04bh,0a5h	; 610e  ..{.....<.....K.
	defb 000h,000h,000h,025h,08fh,05eh,008h,000h,000h,025h,0ffh,0deh,008h,000h,000h,025h	; 611e  ...%.^...%.....%
	defb 0ffh,0deh,084h,000h,000h,025h,0ffh,0deh,084h,000h,000h,025h,0ffh,0cfh,0c2h,000h	; 612e  .....%.....%....
	defb 000h,069h,07fh,08fh,084h,000h,000h,069h,07fh,09eh,084h,000h,001h,0c2h,025h,0b4h	; 613e  .i.....i......%.
	defb 008h,000h,012h,00ch,000h,034h,008h,000h,034h,084h,000h,003h,000h,000h,04bh,008h	; 614e  .....4..4.....K.
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,000h	; 615e  ..........

; ----------------------------------------------------------------------
; DATOS dibujo_6168: Un dibujo de 24 por 31 puntos, con su mascara
;   0x6168..0x6224  (188 bytes)
DATA_dibujo_6168:
	defb 006h,01fh,000h,001h,087h,084h,000h,000h,000h,012h,0d2h,0c2h,000h,000h,000h,034h	; 6168  ...............4
	defb 00fh,069h,000h,000h,000h,007h,01eh,00fh,000h,000h,000h,04bh,04bh,096h,008h,000h	; 6178  .i.........KK...
	defb 000h,069h,07bh,096h,084h,000h,001h,0c2h,034h,009h,0c2h,000h,000h,069h,00fh,01eh	; 6188  .i{.....4....i..
	defb 084h,000h,000h,078h,03ch,03ch,084h,000h,000h,025h,0cfh,0deh,008h,000h,000h,013h	; 6198  ...x<<...%......
	defb 0ffh,0efh,000h,000h,000h,001h,0ffh,0ceh,000h,000h,000h,001h,0ffh,0ceh,000h,000h	; 61a8  ................
	defb 000h,000h,07fh,08ch,000h,000h,000h,000h,07fh,08ch,000h,000h,000h,001h,0adh,0c6h	; 61b8  ................
	defb 000h,000h,000h,001h,0ffh,0ceh,000h,000h,000h,001h,0ffh,0ceh,000h,000h,000h,001h	; 61c8  ................
	defb 0cfh,0ceh,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,001h,0c3h,0c2h,000h,000h	; 61d8  ................
	defb 000h,001h,0c3h,0c2h,000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h,001h,0c3h,084h	; 61e8  ................
	defb 000h,000h,000h,001h,04bh,0c2h,000h,000h,000h,001h,00fh,084h,000h,000h,000h,001h	; 61f8  ....K...........
	defb 00fh,00eh,000h,000h,000h,001h,00fh,00eh,000h,000h,000h,000h,00dh,00eh,000h,000h	; 6208  ................
	defb 000h,000h,001h,00eh,000h,000h,000h,000h,000h,00ch,000h,000h	; 6218  ............

; ----------------------------------------------------------------------
; DATOS dibujo_6224: Un dibujo de 24 por 31 puntos, con su mascara
;   0x6224..0x62e0  (188 bytes)
DATA_dibujo_6224:
	defb 006h,01fh,000h,000h,007h,008h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h	; 6224  ................
	defb 078h,084h,000h,000h,000h,000h,01eh,00ch,000h,000h,000h,000h,04bh,084h,000h,000h	; 6234  x...........K...
	defb 000h,000h,07bh,084h,000h,000h,000h,003h,03ch,00fh,000h,000h,000h,034h,04bh,0b4h	; 6244  ..{.....<....4K.
	defb 008h,000h,000h,069h,08fh,05eh,084h,000h,000h,069h,078h,05eh,086h,000h,001h,0c3h	; 6254  ...i.^...ix^....
	defb 0b4h,096h,0c2h,000h,001h,0b4h,078h,0a5h,0c2h,000h,012h,078h,03ch,078h,069h,000h	; 6264  ......x....x<xi.
	defb 012h,078h,078h,078h,069h,000h,012h,087h,0b4h,0a5h,04ah,000h,001h,009h,078h,00eh	; 6274  .xxxi.....J...x.
	defb 004h,000h,000h,001h,08fh,0ceh,000h,000h,000h,001h,0ffh,0ceh,000h,000h,000h,001h	; 6284  ................
	defb 0cfh,0ceh,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,001h,0c3h,0c2h,000h,000h	; 6294  ................
	defb 000h,001h,0c3h,0c2h,000h,000h,000h,001h,0c3h,0c2h,000h,000h,000h,001h,0c3h,084h	; 62a4  ................
	defb 000h,000h,000h,001h,04bh,0c2h,000h,000h,000h,001h,00fh,084h,000h,000h,000h,001h	; 62b4  ....K...........
	defb 00fh,00eh,000h,000h,000h,001h,00fh,00eh,000h,000h,000h,000h,00dh,00eh,000h,000h	; 62c4  ................
	defb 000h,000h,001h,00eh,000h,000h,000h,000h,000h,00ch,000h,000h	; 62d4  ............

; ----------------------------------------------------------------------
; DATOS dibujo_62E0: Un trozo de la pista: 48 por 32 puntos, y sus colores
;   0x62e0..0x63a5  (197 bytes)
DATA_dibujo_62E0:
	defb 04ch,0a0h,0a4h,0e3h,000h,000h,0ffh,0ffh,000h,000h,000h,007h,000h,000h,0e0h,000h	; 62e0  L...............
	defb 000h,018h,0ffh,0ffh,018h,000h,000h,067h,055h,055h,0e6h,000h,001h,09ah,0aah,0aah	; 62f0  .......gUU......
	defb 0b9h,080h,002h,075h,055h,055h,056h,040h,005h,0aah,0aah,0aah,0abh,0a0h,00bh,055h	; 6300  ...uUUV@.......U
	defb 055h,055h,055h,050h,016h,0aah,0aah,0aah,0aah,0a8h,02dh,055h,055h,055h,055h,054h	; 6310  UUUP......-UUUUT
	defb 02ah,0aah,0aah,0aah,0aah,0b4h,055h,055h,055h,055h,055h,05ah,05ah,0aah,0aah,0aah	; 6320  *.....UUUUUZZ...
	defb 0aah,0aah,0b5h,055h,055h,055h,055h,055h,0aah,0aah,0aah,0aah,0aah,0adh,0b5h,055h	; 6330  ...UUUUU.......U
	defb 055h,055h,055h,055h,0aah,0aah,0aah,0aah,0aah,0adh,0b5h,055h,055h,055h,055h,055h	; 6340  UUUU.......UUUUU
	defb 0aah,0aah,0aah,0aah,0aah,0adh,055h,055h,055h,055h,055h,05ah,05ah,0aah,0aah,0aah	; 6350  ......UUUUUZZ...
	defb 0aah,0aah,02dh,055h,055h,055h,055h,054h,02ah,0aah,0aah,0aah,0aah,0b4h,015h,055h	; 6360  ..-UUUUT*......U
	defb 055h,055h,055h,068h,00ah,0aah,0aah,0aah,0aah,0d0h,005h,0d5h,055h,055h,055h,0a0h	; 6370  UUUh........UUU.
	defb 002h,06ah,0aah,0aah,0aeh,040h,001h,09dh,055h,055h,059h,080h,000h,067h,0aah,0aah	; 6380  .j...@..UUY..g..
	defb 0e6h,000h,000h,018h,0ffh,0ffh,018h,000h,000h,007h,000h,000h,0e0h,000h,000h,000h	; 6390  ................
	defb 0ffh,0ffh,000h,000h,070h	; 63a0

; ----------------------------------------------------------------------
; DATOS dibujo_63A5: Un trozo de la pista: 8 por 56 puntos, y sus colores
;   0x63a5..0x63e2  (61 bytes)
DATA_dibujo_63A5:
	defb 042h,0b8h,0e1h,0e3h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 63a5  B...............
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 63b5  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 63c5  ................
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,070h	; 63d5  ............p

; ----------------------------------------------------------------------
; DATOS dibujo_63E2: Un trozo de la pista: 24 por 40 puntos, y sus colores
;   0x63e2..0x646d  (139 bytes)
DATA_dibujo_63E2:
	defb 046h,0a8h,05eh,064h,0ffh,0ffh,0dfh,0ffh,0ffh,0afh,0bbh,0bfh,04fh,0ffh,0ffh,04fh	; 63e2  F.^d........O..O
	defb 0ffh,0feh,08fh,0ffh,0feh,08fh,0ffh,0fdh,00fh,0ffh,0fah,00fh,0ffh,0fah,00fh,0ffh	; 63f2  ................
	defb 0f4h,00fh,0bbh,0f4h,00fh,0ffh,0e8h,04fh,0ffh,0d0h,04fh,0ffh,0d0h,0cfh,0ffh,0a1h	; 6402  .......O..O.....
	defb 04fh,0ffh,041h,0cfh,0ffh,043h,04fh,003h,086h,0cfh,002h,085h,04fh,057h,08ah,0cfh	; 6412  O.A..CO.....OW..
	defb 0aah,08dh,04fh,0ffh,08ah,0cfh,0feh,08dh,04fh,0ffh,08ah,0ffh,0feh,08dh,01fh,0ffh	; 6422  ..O.....O.......
	defb 08bh,0ffh,0feh,08eh,07bh,003h,08fh,0ffh,002h,088h,07fh,057h,08fh,0ffh,0aah,081h	; 6432  ....{......W....
	defb 0ffh,0ffh,083h,0ffh,0feh,087h,0ffh,0ffh,08fh,0ffh,0feh,08fh,0bbh,0ffh,09fh,0ffh	; 6442  ................
	defb 0feh,0bfh,0ffh,0ffh,0bfh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,070h,078h,078h,070h	; 6452  ............pxxp
	defb 078h,078h,068h,078h,078h,068h,078h,078h,068h,078h,070h	; 6462  xxhxxhxxhxp

; ----------------------------------------------------------------------
; DATOS dibujo_646D: Un trozo de la pista: 24 por 40 puntos, y sus colores
;   0x646d..0x64f8  (139 bytes)
DATA_dibujo_646D:
	defb 046h,0a8h,0e9h,064h,0fbh,0ffh,0ffh,0f5h,0ffh,0ffh,0f2h,0fbh,0bbh,0f2h,0ffh,0ffh	; 646d  F..d............
	defb 0f1h,07fh,0ffh,0f1h,07fh,0ffh,0f0h,0bfh,0ffh,0f0h,05fh,0ffh,0f0h,05fh,0ffh,0f0h	; 647d  .........._.._..
	defb 02fh,0ffh,0f0h,02fh,0bbh,0f2h,017h,0ffh,0f2h,00bh,0ffh,0f3h,00bh,0ffh,0f2h,085h	; 648d  /../............
	defb 0ffh,0f3h,082h,0ffh,0f2h,0c2h,0ffh,0f3h,061h,0c0h,0f2h,0a1h,040h,0f3h,051h,0eah	; 649d  ........a...@.Q.
	defb 0f2h,0b1h,055h,0f3h,051h,0ffh,0f2h,0b1h,07fh,0ffh,051h,0ffh,0f8h,0b1h,07fh,0ffh	; 64ad  ..U.Q.....Q.....
	defb 0d1h,0ffh,0beh,071h,07fh,0ffh,0f1h,0c0h,0feh,011h,040h,0ffh,0f1h,0eah,0ffh,081h	; 64bd  ...q......@.....
	defb 055h,0ffh,0c1h,0ffh,0ffh,0e1h,07fh,0ffh,0f1h,0ffh,0bbh,0f1h,07fh,0ffh,0f9h,0ffh	; 64cd  U...............
	defb 0ffh,0fdh,07fh,0ffh,0fdh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,078h,078h,070h,078h	; 64dd  ............xxpx
	defb 078h,070h,078h,078h,068h,078h,078h,068h,070h,078h,068h	; 64ed  xpxxhxxhpxh

; ----------------------------------------------------------------------
; DATOS dibujo_64F8: Un trozo de la pista: 24 por 8 puntos, y sus colores
;   0x64f8..0x6515  (29 bytes)
DATA_dibujo_64F8:
	defb 046h,088h,014h,0e5h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64f8  F...............
	defb 000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,070h	; 6508  ............p

; ----------------------------------------------------------------------
; DATOS dibujo_6515: Un trozo de la pista: 96 por 8 puntos, y sus colores
;   0x6515..0x657a  (101 bytes)
DATA_dibujo_6515:
	defb 058h,088h,079h,0e5h,0aah,0d0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02fh	; 6515  X.y............/
	defb 055h,0a8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02fh,0aeh,040h,000h,000h	; 6525  U........../.@..
	defb 000h,000h,000h,000h,000h,000h,000h,017h,059h,0a0h,000h,000h,000h,000h,000h,000h	; 6535  ........Y.......
	defb 000h,000h,000h,017h,0e7h,054h,040h,000h,000h,000h,000h,000h,000h,000h,000h,00bh	; 6545  .....T@.........
	defb 01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,000h,000h,000h,000h	; 6555  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6565  ................
	defb 0ffh,0ffh,0ffh,0fdh,070h	; 6575

; ----------------------------------------------------------------------
; DATOS dibujo_657A: Un trozo de la pista: 96 por 8 puntos, y sus colores
;   0x657a..0x65df  (101 bytes)
DATA_dibujo_657A:
	defb 058h,088h,0deh,0e5h,0f4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0aah	; 657a  X...............
	defb 0f4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,0d5h,0e8h,000h,000h,000h	; 658a  ................
	defb 000h,000h,000h,000h,000h,000h,002h,06ah,0e8h,000h,000h,000h,000h,000h,000h,000h	; 659a  .......j........
	defb 000h,000h,005h,09dh,0d0h,000h,000h,000h,000h,000h,000h,000h,000h,001h,02ah,0e7h	; 65aa  ..............*.
	defb 0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,080h,000h,000h,000h	; 65ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 65ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,070h	; 65da

; ----------------------------------------------------------------------
; DATOS dibujo_65DF: Un trozo de la pista: 80 por 8 puntos, y sus colores
;   0x65df..0x6634  (85 bytes)
DATA_dibujo_65DF:
	defb 054h,088h,033h,0e6h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; 65df  T.3.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 65ef  ................
	defb 0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,001h,02ah,0e7h,000h,000h,000h,000h	; 65ff  ..........*.....
	defb 000h,000h,000h,000h,005h,09ah,000h,000h,000h,000h,000h,000h,000h,000h,002h,075h	; 660f  ...............u
	defb 000h,000h,000h,000h,000h,000h,000h,000h,015h,0aah,000h,000h,000h,000h,000h,000h	; 661f  ................
	defb 000h,000h,00bh,055h,070h	; 662f

; ----------------------------------------------------------------------
; DATOS dibujo_6634: Un trozo de la pista: 80 por 8 puntos, y sus colores
;   0x6634..0x6689  (85 bytes)
DATA_dibujo_6634:
	defb 054h,088h,088h,0e6h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; 6634  T...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6644  ................
	defb 0ffh,0ffh,0e7h,054h,080h,000h,000h,000h,000h,000h,000h,000h,0b9h,0a0h,000h,000h	; 6654  ...T............
	defb 000h,000h,000h,000h,000h,000h,056h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 6664  ......V@........
	defb 0abh,0a8h,000h,000h,000h,000h,000h,000h,000h,000h,055h,050h,000h,000h,000h,000h	; 6674  ..........UP....
	defb 000h,000h,000h,000h,070h	; 6684

; ----------------------------------------------------------------------
; DATOS dibujo_6689: Un trozo de la pista: 96 por 8 puntos, y sus colores
;   0x6689..0x66ee  (101 bytes)
DATA_dibujo_6689:
	defb 058h,088h,0edh,0e6h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6689  X...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6699  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66b9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 66c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 66d9  ................
	defb 0ffh,0ffh,0ffh,0ffh,070h	; 66e9

; ----------------------------------------------------------------------
; DATOS dibujo_66EE: Un trozo de la pista: 8 por 8 puntos, y sus colores
;   0x66ee..0x66fb  (13 bytes)
DATA_dibujo_66EE:
	defb 042h,088h,0fah,0e6h,000h,000h,000h,000h,000h,0e0h,0a0h,0e0h,070h	; 66ee  B...........p

; ----------------------------------------------------------------------
; DATOS dibujo_66FB: Un trozo de la pista: 8 por 8 puntos, y sus colores
;   0x66fb..0x6708  (13 bytes)
DATA_dibujo_66FB:
	defb 042h,088h,007h,0e7h,007h,005h,007h,000h,000h,000h,000h,000h,070h	; 66fb  B...........p

; ----------------------------------------------------------------------
; DATOS dibujo_6708: Un trozo de la pista: 8 por 8 puntos, y sus colores
;   0x6708..0x6715  (13 bytes)
DATA_dibujo_6708:
	defb 042h,088h,014h,0e7h,0e0h,0a0h,0e0h,000h,000h,000h,000h,000h,070h	; 6708  B...........p

; ----------------------------------------------------------------------
; DATOS dibujo_6715: Un trozo de la pista: 16 por 32 puntos, y sus colores
;   0x6715..0x675a  (69 bytes)
DATA_dibujo_6715:
	defb 044h,0a0h,059h,0e7h,07fh,0ffh,07fh,0ffh,07bh,0bbh,0bfh,0ffh,0bfh,0ffh,05fh,0ffh	; 6715  D.Y.....{....._.
	defb 0dfh,0ffh,02fh,0ffh,02fh,0ffh,02fh,0ffh,017h,0bbh,017h,0ffh,00bh,0ffh,00bh,0ffh	; 6725  ../././.........
	defb 00dh,0ffh,005h,0ffh,006h,0ffh,002h,0ffh,002h,0fbh,001h,07fh,001h,07fh,001h,0bfh	; 6735  ................
	defb 000h,0bfh,000h,05fh,000h,05fh,000h,02fh,000h,02fh,000h,02fh,000h,017h,000h,017h	; 6745  ..._._./././....
	defb 000h,00bh,000h,00bh,070h	; 6755

; ----------------------------------------------------------------------
; DATOS dibujo_675A: Un trozo de la pista: 16 por 8 puntos, y sus colores
;   0x675a..0x676f  (21 bytes)
DATA_dibujo_675A:
	defb 044h,088h,06eh,0e7h,005h,0ffh,005h,0ffh,005h,0fbh,002h,0ffh,002h,0ffh,001h,07fh	; 675a  D.n.............
	defb 001h,07fh,000h,0bfh,070h	; 676a

; ----------------------------------------------------------------------
; DATOS dibujo_676F: Un trozo de la pista: 16 por 32 puntos, y sus colores
;   0x676f..0x67b4  (69 bytes)
DATA_dibujo_676F:
	defb 044h,0a0h,0b3h,0e7h,0bfh,0ffh,0dfh,0ffh,05fh,0bbh,05fh,0ffh,02fh,0ffh,02fh,0ffh	; 676f  D......._._././.
	defb 017h,0ffh,017h,0ffh,00bh,0ffh,00bh,0ffh,005h,0fbh,005h,0ffh,005h,0ffh,002h,0ffh	; 677f  ................
	defb 002h,0ffh,001h,07fh,001h,07fh,000h,0bfh,000h,0bfh,000h,0bfh,000h,05fh,000h,05fh	; 678f  ............._._
	defb 000h,02fh,000h,02fh,000h,017h,000h,017h,000h,00bh,000h,00bh,000h,00bh,000h,005h	; 679f  ././............
	defb 000h,005h,000h,002h,070h	; 67af

; ----------------------------------------------------------------------
; DATOS dibujo_67B4: Un trozo de la pista: 40 por 8 puntos, y sus colores
;   0x67b4..0x67e1  (45 bytes)
DATA_dibujo_67B4:
	defb 04ah,088h,0e0h,0e7h,0f4h,000h,000h,000h,000h,0e8h,000h,000h,000h,000h,0e8h,000h	; 67b4  J...............
	defb 000h,000h,000h,0d0h,000h,000h,000h,000h,0d0h,000h,000h,000h,000h,09fh,0ffh,0ffh	; 67c4  ................
	defb 0ffh,0ffh,080h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,070h	; 67d4  ............p

; ----------------------------------------------------------------------
; DATOS dibujo_67E1: Un trozo de la pista: 40 por 8 puntos, y sus colores
;   0x67e1..0x680e  (45 bytes)
DATA_dibujo_67E1:
	defb 04ah,088h,00dh,0e8h,000h,000h,000h,000h,02fh,000h,000h,000h,000h,017h,000h,000h	; 67e1  J......./.......
	defb 000h,000h,017h,000h,000h,000h,000h,00bh,000h,000h,000h,000h,00bh,0ffh,0ffh,0ffh	; 67f1  ................
	defb 0ffh,0f9h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,070h	; 6801  ............p

; ----------------------------------------------------------------------
; DATOS dibujo_680E: Un trozo de la pista: 24 por 32 puntos, y sus colores
;   0x680e..0x6873  (101 bytes)
DATA_dibujo_680E:
	defb 046h,0a0h,072h,0e8h,00bh,0ffh,0ffh,005h,0ffh,0ffh,005h,0fbh,0bbh,002h,0ffh,0ffh	; 680e  F.r.............
	defb 002h,0ffh,0ffh,001h,07fh,0ffh,001h,07fh,0ffh,001h,07fh,0ffh,000h,0bfh,0ffh,000h	; 681e  ................
	defb 0bfh,0ffh,000h,05fh,0bbh,000h,05fh,0ffh,000h,02fh,0ffh,000h,02fh,0ffh,000h,02fh	; 682e  ..._.._../../../
	defb 0ffh,000h,017h,0ffh,000h,017h,0ffh,000h,00bh,0ffh,000h,00bh,0fbh,000h,005h,0ffh	; 683e  ................
	defb 000h,005h,0ffh,000h,002h,0ffh,000h,002h,0ffh,000h,002h,0ffh,000h,001h,07fh,000h	; 684e  ................
	defb 001h,07fh,000h,000h,0bfh,000h,000h,0bfh,000h,000h,05fh,000h,000h,05fh,000h,000h	; 685e  .........._.._..
	defb 02fh,000h,000h,02fh,070h	; 686e

; ----------------------------------------------------------------------
; DATOS dibujo_6873: Un trozo de la pista: 16 por 32 puntos, y sus colores
;   0x6873..0x68b8  (69 bytes)
DATA_dibujo_6873:
	defb 044h,0a0h,0b7h,0e8h,0ffh,0fch,0ffh,0fah,0bbh,0fah,0ffh,0fah,0ffh,0f4h,0ffh,0f4h	; 6873  D...............
	defb 0ffh,0e8h,0ffh,0e8h,0ffh,0d0h,0ffh,0d0h,0bfh,0a0h,0ffh,0a0h,0ffh,0a0h,0ffh,040h	; 6883  ...............@
	defb 0ffh,040h,0feh,080h,0feh,080h,0fdh,000h,0fdh,000h,0fdh,000h,0fah,000h,0fah,000h	; 6893  .@..............
	defb 0f4h,000h,0f4h,000h,0e8h,000h,0e8h,000h,0d0h,000h,0d0h,000h,0d0h,000h,0a0h,000h	; 68a3  ................
	defb 0a0h,000h,040h,000h,070h	; 68b3

; ----------------------------------------------------------------------
; DATOS dibujo_68B8: Un trozo de la pista: 16 por 8 puntos, y sus colores
;   0x68b8..0x68cd  (21 bytes)
DATA_dibujo_68B8:
	defb 044h,088h,0cch,0e8h,0ffh,0a0h,0ffh,0a0h,0bfh,0a0h,0ffh,040h,0ffh,040h,0feh,080h	; 68b8  D..........@.@..
	defb 0feh,080h,0fdh,000h,070h	; 68c8

; ----------------------------------------------------------------------
; DATOS dibujo_68CD: Un trozo de la pista: 16 por 32 puntos, y sus colores
;   0x68cd..0x6912  (69 bytes)
DATA_dibujo_68CD:
	defb 044h,0a0h,011h,0e9h,0ffh,0feh,0ffh,0feh,0bbh,0beh,0ffh,0fdh,0ffh,0fdh,0ffh,0fah	; 68cd  D...............
	defb 0ffh,0fah,0ffh,0f4h,0ffh,0f4h,0ffh,0f4h,0bbh,0e8h,0ffh,0e8h,0ffh,0d0h,0ffh,0d0h	; 68dd  ................
	defb 0ffh,0a0h,0ffh,0a0h,0ffh,040h,0ffh,040h,0bfh,040h,0feh,080h,0feh,080h,0fdh,000h	; 68ed  .....@.@.@......
	defb 0fdh,000h,0fah,000h,0fah,000h,0f4h,000h,0f4h,000h,0f4h,000h,0e8h,000h,0e8h,000h	; 68fd  ................
	defb 0d0h,000h,0d0h,000h,070h	; 690d

; ----------------------------------------------------------------------
; DATOS dibujo_6912: Un trozo de la pista: 24 por 32 puntos, y sus colores
;   0x6912..0x6977  (101 bytes)
DATA_dibujo_6912:
	defb 046h,0a0h,076h,0e9h,0ffh,0ffh,0d0h,0ffh,0ffh,0a0h,0bbh,0bfh,0a0h,0ffh,0ffh,040h	; 6912  F.v............@
	defb 0ffh,0ffh,040h,0ffh,0feh,080h,0ffh,0feh,080h,0ffh,0feh,080h,0ffh,0fdh,000h,0ffh	; 6922  ..@.............
	defb 0fdh,000h,0bbh,0fah,000h,0ffh,0fah,000h,0ffh,0f4h,000h,0ffh,0f4h,000h,0ffh,0f4h	; 6932  ................
	defb 000h,0ffh,0e8h,000h,0ffh,0e8h,000h,0ffh,0d0h,000h,0bfh,0d0h,000h,0ffh,0a0h,000h	; 6942  ................
	defb 0ffh,0a0h,000h,0ffh,040h,000h,0ffh,040h,000h,0ffh,040h,000h,0feh,080h,000h,0feh	; 6952  ....@..@..@.....
	defb 080h,000h,0fdh,000h,000h,0fdh,000h,000h,0fah,000h,000h,0fah,000h,000h,0f4h,000h	; 6962  ................
	defb 000h,0f4h,000h,000h,070h	; 6972

; ----------------------------------------------------------------------
; DATOS dibujo_6977: Un trozo de la pista: 8 por 8 puntos, y sus colores
;   0x6977..0x6984  (13 bytes)
DATA_dibujo_6977:
	defb 042h,088h,083h,0e9h,0a0h,0a0h,0a0h,0a0h,0a0h,0bfh,000h,0ffh,070h	; 6977  B...........p

; ----------------------------------------------------------------------
; DATOS dibujo_6984: Un trozo de la pista: 16 por 16 puntos, y sus colores
;   0x6984..0x69ac  (40 bytes)
DATA_dibujo_6984:
	defb 044h,090h,0a8h,069h,0ffh,0ffh,0ffh,0f0h,0bbh,0e0h,0ffh,0c5h,0ffh,0cah,0ffh,0c5h	; 6984  D..i............
	defb 0ffh,0cbh,0ffh,0c7h,0ffh,0cbh,0ffh,0c7h,0ffh,0ffh,0e0h,000h,0c0h,000h,085h,055h	; 6994  ...............U
	defb 08ah,0aah,097h,0ffh,070h,068h,068h,068h	; 69a4  ....phhh

; ----------------------------------------------------------------------
; DATOS dibujo_69AC: Un trozo de la pista: 16 por 56 puntos, y sus colores
;   0x69ac..0x6a2e  (130 bytes)
DATA_dibujo_69AC:
	defb 044h,0b8h,020h,06ah,08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh	; 69ac  D. j............
	defb 08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh	; 69bc  ................
	defb 08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh	; 69cc  ................
	defb 08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh	; 69dc  ................
	defb 08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh	; 69ec  ................
	defb 08fh,0c7h,097h,0cbh,08fh,0c7h,097h,0cbh,08fh,0e7h,097h,0ffh,08fh,0ffh,097h,0ffh	; 69fc  ................
	defb 08fh,0ffh,097h,0ffh,08fh,0ffh,097h,0ffh,08fh,0bbh,097h,0ffh,08fh,0ffh,097h,0ffh	; 6a0c  ................
	defb 0cfh,0ffh,0ffh,0ffh,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 6a1c  ....hhhhhhhhhhhh
	defb 068h,070h	; 6a2c

; ----------------------------------------------------------------------
; DATOS dibujo_6A2E: Un trozo de la pista: 16 por 16 puntos, y sus colores
;   0x6a2e..0x6a56  (40 bytes)
DATA_dibujo_6A2E:
	defb 044h,090h,052h,06ah,0ffh,0ffh,00fh,0ffh,007h,0bbh,0a3h,0ffh,053h,0ffh,0a3h,0ffh	; 6a2e  D.Rj........S...
	defb 0d3h,0ffh,0e3h,0ffh,0d3h,0ffh,0e3h,0ffh,0ffh,0ffh,000h,007h,000h,003h,0aah,0a1h	; 6a3e  ................
	defb 055h,051h,0ffh,0e9h,068h,070h,068h,068h	; 6a4e  UQ..hphh

; ----------------------------------------------------------------------
; DATOS dibujo_6A56: Un trozo de la pista: 16 por 56 puntos, y sus colores
;   0x6a56..0x6ad8  (130 bytes)
DATA_dibujo_6A56:
	defb 044h,0b8h,0cah,06ah,0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h	; 6a56  D..j............
	defb 0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h	; 6a66  ................
	defb 0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h	; 6a76  ................
	defb 0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h	; 6a86  ................
	defb 0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h	; 6a96  ................
	defb 0e3h,0f1h,0d3h,0e9h,0e3h,0f1h,0d3h,0e9h,0e7h,0f1h,0ffh,0e9h,0ffh,0f1h,0ffh,0e9h	; 6aa6  ................
	defb 0ffh,0f1h,0ffh,0e9h,0ffh,0f1h,0ffh,0e9h,0bbh,0f1h,0ffh,0e9h,0ffh,0f1h,0ffh,0e9h	; 6ab6  ................
	defb 0ffh,0f3h,0ffh,0ffh,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 6ac6  ....hhhhhhhhhhhh
	defb 070h,068h	; 6ad6

; ----------------------------------------------------------------------
; DATOS dibujo_6AD8: Un trozo de la pista: 64 por 16 puntos, y sus colores
;   0x6ad8..0x6b5d  (133 bytes)
DATA_dibujo_6AD8:
	defb 050h,090h,05ch,0ebh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h	; 6ad8  P.\.............
	defb 000h,000h,000h,001h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,040h,000h,000h,000h	; 6ae8  ....?.......@...
	defb 000h,000h,000h,006h,07fh,0ffh,0ffh,0ffh,000h,000h,000h,002h,063h,00ch,010h,0e3h	; 6af8  ............c...
	defb 000h,000h,000h,006h,041h,024h,0f2h,049h,000h,000h,000h,00ah,049h,024h,0f2h,049h	; 6b08  ....A$.I....I$.I
	defb 03ch,070h,0e2h,0feh,049h,00ch,070h,0c1h,042h,089h,013h,012h,049h,03ch,0f2h,049h	; 6b18  <p..I.p.B...I<.I
	defb 038h,08ah,014h,022h,041h,03ch,0f2h,049h,005h,0f2h,024h,022h,063h,03ch,012h,049h	; 6b28  8.."A<.I..$"c<.I
	defb 079h,001h,0c8h,042h,07fh,0ffh,0ffh,0ffh,002h,000h,000h,002h,040h,000h,000h,000h	; 6b38  y..B........@...
	defb 000h,000h,000h,006h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,080h,000h,000h,000h	; 6b48  ....?...........
	defb 000h,000h,000h,001h,07ah	; 6b58

; ----------------------------------------------------------------------
; DATOS dibujo_6B5D: Un trozo de la pista: 64 por 16 puntos, y sus colores
;   0x6b5d..0x6be2  (133 bytes)
DATA_dibujo_6B5D:
	defb 050h,090h,0e1h,0ebh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,040h,000h,000h,000h	; 6b5d  P...........@...
	defb 000h,000h,000h,002h,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0b0h,000h,000h,000h	; 6b6d  ................
	defb 000h,000h,000h,00dh,0a0h,000h,040h,000h,038h,000h,000h,005h,0a0h,000h,0e0h,000h	; 6b7d  ......@.8.......
	defb 0f0h,000h,000h,005h,0a0h,001h,0a0h,001h,0e0h,000h,040h,005h,0a0h,001h,060h,007h	; 6b8d  ..........@...`.
	defb 086h,000h,040h,005h,0a0h,003h,0d2h,00eh,00fh,02ah,052h,005h,0a0h,006h,0d6h,00ch	; 6b9d  ..@......*R.....
	defb 059h,07eh,0deh,005h,0a0h,004h,0dch,009h,0d3h,055h,08ch,005h,0a0h,00fh,08ch,00fh	; 6bad  Y~.......U......
	defb 09eh,0fdh,09ch,005h,0a4h,00bh,038h,007h,00ch,0a8h,094h,005h,0aeh,001h,0f0h,000h	; 6bbd  ......8.........
	defb 0e3h,010h,000h,00dh,09bh,0ffh,0dfh,0ffh,0ffh,0ffh,0ffh,0f9h,040h,000h,000h,000h	; 6bcd  ............@...
	defb 000h,000h,000h,002h,069h	; 6bdd

; ----------------------------------------------------------------------
; DATOS dibujo_6BE2: Un trozo de la pista: 16 por 16 puntos, y sus colores
;   0x6be2..0x6c0a  (40 bytes)
DATA_dibujo_6BE2:
	defb 044h,090h,006h,06ch,0ffh,0ffh,0ffh,000h,0beh,07fh,0feh,0c0h,0feh,09fh,0fch,0a3h	; 6be2  D..l............
	defb 01dh,081h,0fdh,049h,0f9h,049h,0fbh,049h,0fah,0c1h,0f2h,0e3h,0f2h,07fh,0f3h,000h	; 6bf2  ...I.I.I........
	defb 079h,0ffh,0fch,000h,078h,07ah,078h,07ah	; 6c02  y...xzxz

; ----------------------------------------------------------------------
; DATOS dibujo_6C0A: Un trozo de la pista: 64 por 16 puntos, y sus colores
;   0x6c0a..0x6c9e  (148 bytes)
DATA_dibujo_6C0A:
	defb 050h,090h,08eh,06ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cfh,0ffh,09fh,0f9h	; 6c0a  P..l............
	defb 0ffh,07fh,07fh,0e7h,0d7h,0ffh,0bfh,0f4h,0feh,0beh,03fh,0d7h,0e7h,0ffh,0dfh,0f9h	; 6c1a  ..........?.....
	defb 0ffh,07eh,03fh,0e7h,0cfh,01fh,0deh,03ah,0f3h,07fh,07dh,0fbh,0d5h,0bfh,08dh,07eh	; 6c2a  .~?....:..}....~
	defb 07ah,03fh,0bah,0fbh,0abh,017h,08eh,09fh,072h,03fh,0f8h,0f5h,0bfh,0efh,0bfh,0dbh	; 6c3a  z?......r?......
	defb 0feh,0ffh,0ffh,0edh,0f7h,0dfh,0efh,07fh,07fh,0bfh,0beh,0f7h,0c7h,077h,0deh,0abh	; 6c4a  .............w..
	defb 07eh,037h,079h,02ch,0c7h,0fbh,08dh,05fh,07eh,03ah,0b0h,0b4h,0ffh,0fbh,0feh,0ddh	; 6c5a  ~7y,..._~:......
	defb 0ffh,0f7h,070h,0fdh,0f9h,0f9h,0dfh,0f0h,097h,069h,0cbh,0c7h,0eeh,0cbh,0ddh,01dh	; 6c6a  ..p......i......
	defb 0ffh,0f7h,0f5h,075h,0f7h,073h,084h,06fh,0feh,09bh,0fbh,0aeh,0f6h,0a3h,085h,07bh	; 6c7a  ...u.s.o.......{
	defb 0feh,097h,0f5h,055h,028h,078h,070h,038h,060h,068h,078h,070h,038h,070h,078h,068h	; 6c8a  ...U(xp8`hxp8pxh
	defb 038h,070h,038h,078h	; 6c9a

; ----------------------------------------------------------------------
; DATOS dibujo_6C9E: Un trozo de la pista: 16 por 16 puntos, y sus colores
;   0x6c9e..0x6cc3  (37 bytes)
DATA_dibujo_6C9E:
	defb 044h,090h,0c2h,0ech,0ffh,0ffh,0ffh,0ffh,0bbh,0bbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6c9e  D...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bbh,0bbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6cae  ................
	defb 0ffh,0ffh,0ffh,0ffh,070h	; 6cbe

; ----------------------------------------------------------------------
; DATOS dibujo_6CC3: Un trozo de la pista: 96 por 8 puntos, y sus colores
;   0x6cc3..0x6d28  (101 bytes)
DATA_dibujo_6CC3:
	defb 058h,088h,027h,0edh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6cc3  X.'.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bbh,0bbh,0bbh,0bbh	; 6cd3  ................
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ce3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6cf3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 6d03  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6d13  ................
	defb 0ffh,0ffh,0ffh,0ffh,070h	; 6d23

; ----------------------------------------------------------------------
; DATOS dibujo_del_menu_1: El de arriba a la izquierda: trece columnas por
;   dieciseis lineas, y los colores
;   0x6d28..0x6e14  (236 bytes)
DATA_dibujo_del_menu_1:
	defb 00dh,010h,00fh,0ffh,087h,0feh,01fh,0f8h,01fh,0ffh,00fh,0ffh,0f7h,0ffh,0fch,010h	; 6d28  ................
	defb 000h,088h,001h,010h,008h,010h,000h,088h,000h,014h,001h,004h,02fh,0feh,097h,0feh	; 6d38  ............/...
	defb 097h,0e8h,017h,0ffh,04bh,0ffh,0d5h,0fdh,074h,05fh,0feh,0afh,0ffh,053h,0c8h,013h	; 6d48  ....K...t_...S..
	defb 0ffh,0a9h,0ffh,0d4h,0fdh,064h,05eh,01eh,0afh,00fh,04bh,0d0h,00bh,087h,0a5h,0c1h	; 6d58  .....d^...K.....
	defb 0d2h,0deh,068h,05eh,0c0h,0aeh,0f7h,04bh,0d0h,00bh,0bbh,0a5h,0dch,012h,0ceh,068h	; 6d68  ..h^...K.......h
	defb 05eh,0ffh,02eh,097h,04bh,0dfh,0cbh,0abh,0a5h,0c3h,0f2h,0ceh,068h,05eh,080h,0aeh	; 6d78  ^...K.......h^..
	defb 097h,04bh,0d0h,04bh,0abh,0a5h,0fah,002h,0cfh,068h,05eh,0beh,0aeh,097h,04bh,0d7h	; 6d88  .K.K.....h^...K.
	defb 04bh,0abh,0a5h,0c3h,0f2h,0d7h,068h,05eh,0deh,0aeh,0f7h,04bh,0c7h,04bh,0bbh,0a5h	; 6d98  K.....h^...K.K..
	defb 0dch,012h,0d7h,068h,05eh,01eh,0afh,00fh,04bh,0ffh,04bh,087h,0a5h,0c1h,0d2h,0d7h	; 6da8  ...h^...K.K.....
	defb 0e8h,05fh,0feh,0afh,0ffh,04bh,0ffh,053h,0ffh,0a9h,0ffh,0d4h,0dbh,0e8h,02fh,0fdh	; 6db8  ._...K.S....../.
	defb 017h,0feh,085h,0ffh,057h,0ffh,04bh,0ffh,0d5h,0dbh,0e8h,010h,002h,008h,001h,002h	; 6dc8  ....W.K.........
	defb 000h,050h,000h,088h,000h,014h,018h,008h,00fh,0fch,007h,0feh,001h,0ffh,0dfh,0ffh	; 6dd8  .P..............
	defb 00fh,0ffh,0f7h,0f7h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6de8  ................
	defb 000h,000h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,071h	; 6df8  ..!!!!!!!!!!!!!q
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 6e08  qqqqqqqqqqqq

; ----------------------------------------------------------------------
; DATOS dibujo_del_menu_2: El de arriba a la derecha
;   0x6e14..0x6f00  (236 bytes)
DATA_dibujo_del_menu_2:
	defb 00dh,010h,07fh,0fch,003h,0feh,001h,0ffh,0f7h,0f8h,0fbh,0ffh,0fdh,0ffh,0ffh,040h	; 6e14  ...............@
	defb 002h,004h,001h,002h,000h,014h,009h,00ah,000h,005h,000h,001h,05fh,0fdh,00bh,0feh	; 6e24  ............_...
	defb 085h,0ffh,0d5h,0eah,0eah,0ffh,0f5h,07fh,0fdh,04fh,0feh,097h,0ffh,04bh,0ffh,0d4h	; 6e34  .........O...K..
	defb 0edh,0eah,07fh,0f5h,07fh,0fdh,02eh,01eh,097h,007h,04bh,080h,012h,0ebh,0d1h,070h	; 6e44  ..........K....p
	defb 075h,063h,09dh,02eh,0eeh,097h,077h,04bh,0bfh,0f2h,0e7h,0a1h,077h,005h,00bh,0a1h	; 6e54  uc....wK....w...
	defb 02eh,01dh,017h,007h,04bh,080h,042h,0ffh,041h,070h,0fdh,0fbh,0bfh,02fh,0fah,017h	; 6e64  ....K.B.Ap.../..
	defb 0ffh,045h,0ffh,0a2h,0feh,081h,07eh,080h,00bh,0a0h,02eh,01dh,017h,0ffh,042h,001h	; 6e74  .E....~.......B.
	defb 0d2h,0ffh,041h,070h,0fch,00bh,0a0h,02eh,0eeh,097h,007h,04fh,0fdh,0d2h,0e7h,0a1h	; 6e84  ..Ap.......O....
	defb 077h,004h,00bh,0a0h,02eh,01eh,097h,077h,048h,001h,0d2h,0ebh,0d1h,070h,074h,00bh	; 6e94  w......wH....pt.
	defb 0a0h,04fh,0feh,0a7h,057h,02bh,0ffh,0d4h,0edh,0eah,07fh,0f4h,013h,090h,05fh,0fdh	; 6ea4  .O..W+........_.
	defb 02fh,057h,0abh,0ffh,0a5h,0eah,0eah,0ffh,0f4h,017h,0d0h,040h,002h,020h,050h,028h	; 6eb4  /W.........@. P(
	defb 000h,044h,009h,00ah,000h,004h,010h,010h,07fh,0fch,03fh,0dfh,0efh,0ffh,087h,0f8h	; 6ec4  .D........?.....
	defb 0fbh,0ffh,0fch,01fh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ed4  ................
	defb 000h,000h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,0f1h	; 6ee4  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 6ef4  ............

; ----------------------------------------------------------------------
; DATOS listas_de_la_pista: La de cada trozo de 256 puntos
;   0x6f00..0x6f0c  (12 bytes)
DATA_listas_de_la_pista:
	defb 000h,000h,000h,000h,013h,072h,084h,072h,04fh,073h,04fh,073h	; 6f00  .....r.rOsOs

; ----------------------------------------------------------------------
; DATOS trozos_de_la_pista: Cada uno: que dibujo, su X y su Y
;   0x6f0c..0x7213  (775 bytes)
DATA_trozos_de_la_pista:
	defb 020h,060h,005h,020h,001h,020h,060h,005h,030h,001h,020h,070h,005h,030h,001h,020h	; 6f0c   `. . `.0. p.0. 
	defb 080h,005h,060h,001h,020h,0b8h,003h,020h,001h,020h,0a0h,003h,030h,001h,020h,0b0h	; 6f1c  ..`. .. . ..0. .
	defb 003h,030h,001h,002h,0a0h,003h,010h,001h,020h,090h,003h,060h,001h,01ch,0d0h,004h	; 6f2c  .0...... ..`....
	defb 0f8h,000h,01ch,050h,004h,0f8h,000h,000h,078h,004h,050h,001h,000h,0f8h,004h,050h	; 6f3c  ...P....x.P....P
	defb 001h,000h,0f8h,003h,050h,001h,004h,0b8h,003h,0a0h,001h,004h,050h,005h,0a0h,001h	; 6f4c  ....P.......P...
	defb 009h,0d0h,003h,0a0h,001h,009h,030h,004h,0a0h,001h,009h,090h,004h,0a0h,001h,009h	; 6f5c  ......0.........
	defb 0f0h,004h,0a0h,001h,00bh,0b8h,003h,088h,001h,00bh,0c8h,003h,088h,001h,00bh,0d8h	; 6f6c  ................
	defb 003h,088h,001h,00bh,0e8h,003h,088h,001h,00bh,0f8h,003h,088h,001h,00bh,008h,004h	; 6f7c  ................
	defb 088h,001h,00bh,0d8h,003h,038h,001h,00bh,0e8h,003h,038h,001h,00bh,0f8h,003h,038h	; 6f8c  .....8....8....8
	defb 001h,00bh,008h,004h,038h,001h,00bh,018h,004h,038h,001h,00bh,018h,004h,088h,001h	; 6f9c  ....8....8......
	defb 00bh,028h,004h,038h,001h,00bh,038h,004h,040h,001h,00bh,028h,004h,088h,001h,00bh	; 6fac  .(.8..8.@..(....
	defb 038h,004h,080h,001h,00ah,048h,004h,070h,001h,00ch,048h,004h,048h,001h,00ch,050h	; 6fbc  8....H.p..H.H..P
	defb 004h,068h,001h,00ah,050h,004h,050h,001h,00bh,038h,005h,038h,001h,00bh,028h,005h	; 6fcc  .h..P.P..8.8..(.
	defb 038h,001h,00bh,018h,005h,038h,001h,00bh,008h,005h,038h,001h,00bh,0f8h,004h,038h	; 6fdc  8....8....8....8
	defb 001h,00bh,0e8h,004h,038h,001h,00bh,058h,005h,088h,001h,00bh,048h,005h,088h,001h	; 6fec  ....8..X....H...
	defb 00bh,038h,005h,088h,001h,00bh,028h,005h,088h,001h,00bh,018h,005h,088h,001h,00bh	; 6ffc  .8....(.........
	defb 008h,005h,088h,001h,00bh,0f8h,004h,088h,001h,00bh,0e8h,004h,088h,001h,00bh,0d8h	; 700c  ................
	defb 004h,080h,001h,00ah,0d0h,004h,070h,001h,00ch,0c8h,004h,068h,001h,00ch,0c8h,004h	; 701c  ......p....h....
	defb 058h,001h,00ch,0d0h,004h,048h,001h,00bh,0d8h,004h,040h,001h,00eh,058h,005h,038h	; 702c  X....H....@..X.8
	defb 001h,00fh,060h,005h,040h,001h,00dh,050h,005h,018h,001h,010h,090h,003h,0a0h,001h	; 703c  ..`.@..P........
	defb 011h,068h,005h,0a0h,001h,012h,078h,005h,080h,001h,00dh,070h,005h,060h,001h,00bh	; 704c  .h....x....p.`..
	defb 068h,005h,088h,001h,00bh,048h,005h,038h,001h,00bh,0a8h,003h,088h,001h,00bh,0c8h	; 705c  h....H.8........
	defb 003h,038h,001h,003h,068h,005h,010h,001h,016h,090h,003h,080h,001h,015h,0c0h,003h	; 706c  .8..h...........
	defb 018h,001h,014h,0b8h,003h,038h,001h,015h,0a0h,003h,060h,001h,013h,0b0h,003h,040h	; 707c  .....8....`....@
	defb 001h,007h,0b8h,003h,050h,001h,006h,0a8h,003h,068h,001h,005h,018h,005h,068h,001h	; 708c  ....P....h....h.
	defb 008h,018h,005h,050h,001h,001h,090h,004h,070h,001h,001h,090h,004h,018h,001h,017h	; 709c  ...P....p.......
	defb 090h,004h,0a0h,001h,01ch,0d0h,003h,0f8h,000h,01dh,010h,004h,0f8h,000h,01dh,090h	; 70ac  ................
	defb 004h,0f8h,000h,01dh,010h,005h,0f8h,000h,01fh,0d0h,003h,0e8h,000h,01fh,010h,004h	; 70bc  ................
	defb 0e8h,000h,01fh,050h,004h,0e8h,000h,01fh,090h,004h,0e8h,000h,01fh,0d0h,004h,0e8h	; 70cc  ...P............
	defb 000h,01fh,010h,005h,0e8h,000h,018h,090h,003h,020h,001h,019h,090h,003h,030h,001h	; 70dc  ......... ....0.
	defb 01ah,080h,005h,020h,001h,01bh,080h,005h,030h,001h,020h,090h,003h,070h,001h,020h	; 70ec  ... ....0. ..p. 
	defb 0a0h,003h,050h,001h,020h,0a0h,003h,040h,001h,020h,090h,003h,010h,001h,020h,0b8h	; 70fc  ..P. ..@. .... .
	defb 003h,010h,001h,020h,080h,005h,070h,001h,020h,070h,005h,050h,001h,020h,070h,005h	; 710c  ... ..p. p.P. p.
	defb 040h,001h,020h,058h,005h,010h,001h,020h,080h,005h,010h,001h,020h,080h,003h,010h	; 711c  @. X... .... ...
	defb 001h,020h,080h,003h,020h,001h,020h,080h,003h,030h,001h,020h,080h,003h,040h,001h	; 712c  . .. . ..0. ..@.
	defb 020h,080h,003h,050h,001h,020h,080h,003h,060h,001h,020h,080h,003h,070h,001h,020h	; 713c   ..P. ..`. ..p. 
	defb 080h,003h,080h,001h,020h,080h,003h,090h,001h,020h,080h,003h,0a0h,001h,020h,090h	; 714c  .... .... .... .
	defb 005h,010h,001h,020h,090h,005h,020h,001h,020h,090h,005h,030h,001h,020h,090h,005h	; 715c  ... .. . ..0. ..
	defb 040h,001h,020h,090h,005h,050h,001h,020h,090h,005h,060h,001h,020h,090h,005h,070h	; 716c  @. ..P. ..`. ..p
	defb 001h,020h,090h,005h,080h,001h,020h,090h,005h,090h,001h,020h,090h,005h,0a0h,001h	; 717c  . .... .... ....
	defb 020h,050h,005h,008h,001h,020h,0c0h,003h,008h,001h,021h,080h,003h,0a8h,001h,021h	; 718c   P... ....!....!
	defb 0e0h,003h,0a8h,001h,021h,040h,004h,0a8h,001h,021h,0a0h,004h,0a8h,001h,021h,000h	; 719c  ....!@...!....!.
	defb 005h,0a8h,001h,021h,060h,005h,0a8h,001h,021h,0d0h,003h,010h,001h,021h,030h,004h	; 71ac  ...!`...!....!0.
	defb 010h,001h,021h,090h,004h,010h,001h,021h,0f0h,004h,010h,001h,021h,080h,003h,008h	; 71bc  ..!....!....!...
	defb 001h,021h,0e0h,003h,008h,001h,021h,040h,004h,008h,001h,021h,0a0h,004h,008h,001h	; 71cc  .!....!@...!....
	defb 021h,000h,005h,008h,001h,021h,060h,005h,008h,001h,021h,050h,005h,0e8h,000h,021h	; 71dc  !....!`...!P...!
	defb 050h,005h,0f0h,000h,021h,050h,005h,0f8h,000h,021h,050h,005h,000h,001h,021h,070h	; 71ec  P...!P...!P...!p
	defb 003h,0e8h,000h,021h,070h,003h,0f0h,000h,021h,070h,003h,0f8h,000h,021h,070h,003h	; 71fc  ...!p...!p...!p.
	defb 000h,001h,01eh,0c8h,003h,0f8h,000h	; 720c

; ----------------------------------------------------------------------
; DATOS que_trozos_se_ven: Tres listas: cuantos, y donde esta cada uno
;   0x7213..0x7432  (543 bytes)
DATA_que_trozos_se_ven:
	defb 038h,020h,06fh,025h,06fh,02ah,06fh,02fh,06fh,034h,06fh,04dh,06fh,052h,06fh,05ch	; 7213  8 o%o*o/o4oMoRo\
	defb 06fh,070h,06fh,075h,06fh,07ah,06fh,07fh,06fh,084h,06fh,08eh,06fh,093h,06fh,098h	; 7223  opouozo.o.o.o.o.
	defb 06fh,047h,070h,065h,070h,06ah,070h,074h,070h,079h,070h,07eh,070h,083h,070h,088h	; 7233  oGpepjptpyp~p.p.
	defb 070h,08dh,070h,092h,070h,0b0h,070h,0c4h,070h,0e2h,070h,0e7h,070h,0f6h,070h,0fbh	; 7243  p.p.p.p.p.p.p.p.
	defb 070h,000h,071h,005h,071h,00ah,071h,028h,071h,02dh,071h,032h,071h,037h,071h,03ch	; 7253  p.q.q.q(q-q2q7q<
	defb 071h,041h,071h,046h,071h,04bh,071h,050h,071h,055h,071h,091h,071h,096h,071h,09bh	; 7263  qAqFqKqPqUq.q.q.
	defb 071h,0b4h,071h,0c8h,071h,0cdh,071h,0fah,071h,0ffh,071h,004h,072h,009h,072h,00eh	; 7273  q.q.q.q.q.q.r.r.
	defb 072h,065h,020h,06fh,025h,06fh,02ah,06fh,02fh,06fh,034h,06fh,039h,06fh,03eh,06fh	; 7283  re o%o*o/o4o9o>o
	defb 043h,06fh,048h,06fh,04dh,06fh,052h,06fh,05ch,06fh,061h,06fh,066h,06fh,06bh,06fh	; 7293  CoHoMoRo\oaofoko
	defb 070h,06fh,075h,06fh,07ah,06fh,07fh,06fh,084h,06fh,089h,06fh,08eh,06fh,093h,06fh	; 72a3  pouozo.o.o.o.o.o
	defb 098h,06fh,09dh,06fh,0a2h,06fh,0a7h,06fh,0ach,06fh,0b1h,06fh,0b6h,06fh,0bbh,06fh	; 72b3  .o.o.o.o.o.o.o.o
	defb 0c0h,06fh,0c5h,06fh,0cah,06fh,0cfh,06fh,0e8h,06fh,0edh,06fh,010h,070h,015h,070h	; 72c3  .o.o.o.o.o.o.p.p
	defb 01ah,070h,01fh,070h,024h,070h,029h,070h,02eh,070h,033h,070h,047h,070h,065h,070h	; 72d3  .p.p$p)p.p3pGpep
	defb 06ah,070h,074h,070h,079h,070h,07eh,070h,083h,070h,088h,070h,08dh,070h,092h,070h	; 72e3  jptpyp~p.p.p.p.p
	defb 0a1h,070h,0a6h,070h,0abh,070h,0b0h,070h,0b5h,070h,0bah,070h,0c4h,070h,0c9h,070h	; 72f3  .p.p.p.p.p.p.p.p
	defb 0ceh,070h,0d3h,070h,0d8h,070h,0e2h,070h,0e7h,070h,0f6h,070h,0fbh,070h,000h,071h	; 7303  .p.p.p.p.p.p.p.q
	defb 005h,071h,00ah,071h,028h,071h,02dh,071h,032h,071h,037h,071h,03ch,071h,041h,071h	; 7313  .q.q(q-q2q7q<qAq
	defb 046h,071h,04bh,071h,050h,071h,055h,071h,091h,071h,096h,071h,09bh,071h,0a0h,071h	; 7323  FqKqPqUq.q.q.q.q
	defb 0a5h,071h,0b4h,071h,0b9h,071h,0beh,071h,0c3h,071h,0c8h,071h,0cdh,071h,0d2h,071h	; 7333  .q.q.q.q.q.q.q.q
	defb 0d7h,071h,0fah,071h,0ffh,071h,004h,072h,009h,072h,00eh,072h,06ch,00ch,06fh,011h	; 7343  .q.q.q.r.r.rl.o.
	defb 06fh,016h,06fh,01bh,06fh,039h,06fh,03eh,06fh,043h,06fh,048h,06fh,04dh,06fh,057h	; 7353  o.o.o9o>oCoHoMoW
	defb 06fh,05ch,06fh,061h,06fh,066h,06fh,06bh,06fh,089h,06fh,09dh,06fh,0a2h,06fh,0a7h	; 7363  o\oaofoko.o.o.o.
	defb 06fh,0ach,06fh,0b1h,06fh,0b6h,06fh,0bbh,06fh,0c0h,06fh,0c5h,06fh,0cah,06fh,0cfh	; 7373  o.o.o.o.o.o.o.o.
	defb 06fh,0d4h,06fh,0d9h,06fh,0deh,06fh,0e3h,06fh,0e8h,06fh,0edh,06fh,0f2h,06fh,0f7h	; 7383  o.o.o.o.o.o.o.o.
	defb 06fh,0fch,06fh,001h,070h,006h,070h,00bh,070h,010h,070h,015h,070h,01ah,070h,01fh	; 7393  o.o.p.p.p.p.p.p.
	defb 070h,024h,070h,029h,070h,02eh,070h,033h,070h,038h,070h,03dh,070h,042h,070h,04ch	; 73a3  p$p)p.p3p8p=pBpL
	defb 070h,051h,070h,056h,070h,05bh,070h,060h,070h,06fh,070h,08dh,070h,092h,070h,097h	; 73b3  pQpVp[p`pop.p.p.
	defb 070h,09ch,070h,0a1h,070h,0a6h,070h,0abh,070h,0b0h,070h,0b5h,070h,0bah,070h,0bfh	; 73c3  p.p.p.p.p.p.p.p.
	defb 070h,0c4h,070h,0c9h,070h,0ceh,070h,0d3h,070h,0d8h,070h,0ddh,070h,0ech,070h,0f1h	; 73d3  p.p.p.p.p.p.p.p.
	defb 070h,00fh,071h,014h,071h,019h,071h,01eh,071h,023h,071h,05ah,071h,05fh,071h,064h	; 73e3  p.q.q.q.q#qZq_qd
	defb 071h,069h,071h,06eh,071h,073h,071h,078h,071h,07dh,071h,082h,071h,087h,071h,08ch	; 73f3  qiqnqsqxq}q.q.q.
	defb 071h,09bh,071h,0a0h,071h,0a5h,071h,0aah,071h,0afh,071h,0b4h,071h,0b9h,071h,0beh	; 7403  q.q.q.q.q.q.q.q.
	defb 071h,0c3h,071h,0cdh,071h,0d2h,071h,0d7h,071h,0dch,071h,0e1h,071h,0e6h,071h,0ebh	; 7413  q.q.q.q.q.q.q.q.
	defb 071h,0f0h,071h,0f5h,071h,000h,000h,000h,000h,013h,072h,084h,072h,04fh,073h	; 7423  q.q.q.....r.rOs

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_pista: Donde esta cada dibujo
;   0x7432..0x7476  (68 bytes)
DATA_dibujos_de_la_pista:
	defb 0e0h,062h,0a5h,063h,0e2h,063h,06dh,064h,0f8h,064h,015h,065h,07ah,065h,0dfh,065h	; 7432  .b.c.cmd.d.eze.e
	defb 034h,066h,089h,066h,0eeh,066h,0fbh,066h,008h,067h,015h,067h,05ah,067h,06fh,067h	; 7442  4f.f.f.f.g.gZgog
	defb 0b4h,067h,0e1h,067h,00eh,068h,073h,068h,0b8h,068h,0cdh,068h,012h,069h,077h,069h	; 7452  .g.g.hsh.h.h.iwi
	defb 084h,069h,0ach,069h,02eh,06ah,056h,06ah,0d8h,06ah,05dh,06bh,0e2h,06bh,00ah,06ch	; 7462  .i.i.jVj.j]k.k.l
	defb 09eh,06ch,0c3h,06ch	; 7472

; ======================================================================
; CODIGO 0x7476..0x7539  (195 bytes)
; ======================================================================


anima:		; La animacion IY
	ld c,000h		;7476
	call anima_desde		;7478   ; la animacion IY, desde la C
	neg		;747b   ; A, con el signo cambiado
	neg		;747d   ; A, con el signo cambiado
	ret			;747f   ; fin de anima
anima_desde:		; La animacion IY, desde la C
	push iy		;7480   ; guarda IY mientras llama a mezcla_azar
	ld e,(iy+000h)		;7482   ; imagenes por postura, o la primera
	inc iy		;7485   ; IY al byte siguiente: imagenes por postura, o la primera
	ld b,000h		;7487
	add iy,bc		;7489   ; IY + BC
	ld c,(iy+000h)		;748b   ; imagenes por postura, o la primera
	ld b,(iy+001h)		;748e   ; la ultima postura
	call mezcla_azar		;7491   ; un paso de la cuenta del azar
	pop iy		;7494   ; IY otra vez, como en 0x7480
	ret			;7496   ; fin de anima_desde
guarda_su_sitio:		; Su X y su Y, antes de moverse
	ld l,(ix+00eh)		;7497   ; X
	ld h,(ix+00fh)		;749a   ; X, byte alto
	ld (08af9h),hl		;749d   ; guarda su X, antes de moverse
	ld l,(ix+00ch)		;74a0   ; Y
	ld h,(ix+00dh)		;74a3   ; Y, byte alto
	ld (08afbh),hl		;74a6   ; guarda su Y, antes de moverse
	ret			;74a9   ; fin de guarda_su_sitio
suma_velocidad:		; Suma la velocidad a la posicion
	call guarda_su_sitio		;74aa   ; su X y su Y, antes de moverse
	ld c,(ix+009h)		;74ad   ; velocidad en Y
	call extiende		;74b0   ; BC, C con su signo
	add hl,bc			;74b3   ; HL + BC
	ld (ix+00ch),l		;74b4   ; guarda Y
	ld (ix+00dh),h		;74b7   ; guarda Y, byte alto
	ld hl,(08af9h)		;74ba   ; su X, antes de moverse
	ld c,(ix+008h)		;74bd   ; velocidad en X
	call extiende		;74c0   ; BC, C con su signo
	add hl,bc			;74c3   ; HL + BC
	ld (ix+00eh),l		;74c4   ; guarda X
	ld (ix+00fh),h		;74c7   ; guarda X, byte alto
	ret			;74ca   ; fin de suma_velocidad
azar:		; Un numero al azar en A
	push hl			;74cb   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	push de			;74cc   ; guarda DE: hace falta para otra cosa (la semilla del azar)
	ld de,(08af4h)		;74cd   ; la semilla del azar
	ld h,e			;74d1   ; la semilla del azar, byte bajo, a H
	ld l,0fdh		;74d2
	ld a,d			;74d4   ; la semilla del azar, byte alto, a A
	sbc hl,de		;74d5   ; HL - la semilla del azar
	sbc a,000h		;74d7   ; la semilla del azar, byte alto - 0, con el acarreo
	sbc hl,de		;74d9   ; HL - la semilla del azar
	sbc a,000h		;74db   ; la semilla del azar, byte alto - 0, con el acarreo
	ld e,a			;74dd   ; la semilla del azar, byte alto, a E
	ld d,000h		;74de
	sbc hl,de		;74e0   ; HL - DE
	jr nc,guarda_azar		;74e2   ; no: guarda la semilla nueva y da su byte bajo
	inc hl			;74e4   ; HL al byte siguiente, para la proxima
guarda_azar:		; Guarda la semilla nueva y da su byte bajo
	ld (08af4h),hl		;74e5   ; guarda la semilla del azar
	ld a,l			;74e8
	pop de			;74e9   ; DE otra vez, como en 0x74CC
	pop hl			;74ea   ; HL otra vez, como en 0x74CB
	ret			;74eb   ; fin de guarda_azar
mezcla_azar:		; Un paso de la cuenta del azar
	inc b			;74ec
	ld a,(ix+00ah)		;74ed   ; postura
	cp c			;74f0   ; postura, contra C
	jr c,empieza_postura		;74f1   ; si: pone la primera postura
	cp b			;74f3   ; postura, contra B
	jr c,empieza_postura_1		;74f4   ; si: adelante, a 0x74FE: imagenes de esta postura
empieza_postura:		; Pone la primera postura
	ld (ix+00ah),c		;74f6   ; guarda postura
	xor a			;74f9   ; A a cero, para imagenes de esta postura
	ld (ix+004h),a		;74fa   ; guarda imagenes de esta postura
	ret			;74fd   ; fin de empieza_postura
empieza_postura_1:
	ld a,(ix+004h)		;74fe   ; imagenes de esta postura
	cp e			;7501   ; imagenes de esta postura, contra E
	jr nc,empieza_postura_2		;7502   ; no: adelante, a 0x7509: postura
	inc (ix+004h)		;7504   ; imagenes de esta postura, uno mas
	xor a			;7507   ; A a cero y Z
	ret			;7508   ; sale con A a cero y Z de empieza_postura
empieza_postura_2:
	ld a,(ix+00ah)		;7509   ; postura
	inc a			;750c   ; postura + 1
	cp b			;750d   ; postura, contra B
	jr nc,empieza_postura_3		;750e   ; no: adelante, a 0x7519: postura
	ld (ix+00ah),a		;7510   ; guarda postura
	xor a			;7513   ; A a cero, para imagenes de esta postura
	ld (ix+004h),a		;7514   ; guarda imagenes de esta postura
	scf			;7517   ; acarreo: empieza_postura dice que no
	ret			;7518   ; sale con acarreo de empieza_postura
empieza_postura_3:
	dec b			;7519
	ld a,b			;751a
	ld (ix+00ah),c		;751b   ; guarda postura
	ld (ix+004h),000h		;751e   ; imagenes de esta postura, a cero
	scf			;7522   ; acarreo: empieza_postura dice que no
	ret			;7523   ; sale con acarreo de empieza_postura
lado_del_balon:		; Acarreo segun a que lado esta el balon
	ld hl,(08e90h)		;7524   ; X del balon
resta_x_de:		; Compara HL con la X de la ficha
	ld e,(ix+00eh)		;7527   ; X
	ld d,(ix+00fh)		;752a   ; X, byte alto
resta_x:		; Compara HL y DE
	or a			;752d   ; sin acarreo, para restar bien
	sbc hl,de		;752e   ; HL - DE
	ret nc			;7530   ; sale de resta_x si no hay acarreo
	ex de,hl			;7531   ; HL pasa a DE: X del balon
	ld hl,00000h		;7532
	or a			;7535   ; sin acarreo, para restar bien
	sbc hl,de		;7536   ; HL - DE
	ret			;7538   ; fin de resta_x

; ----------------------------------------------------------------------
; DATOS suelto_y_del_balon: Comparar con la Y del balon; nadie lo llama
;   0x7539..0x753c  (3 bytes)
DATA_suelto_y_del_balon:
	defb 02ah,08eh,08eh	; 7539

; ======================================================================
; CODIGO 0x753c..0x7545  (9 bytes)
; ======================================================================


resta_y_de:		; Compara HL con la Y de la ficha
	ld e,(ix+00ch)		;753c   ; Y
	ld d,(ix+00dh)		;753f   ; Y, byte alto
	jp resta_x		;7542   ; compara HL y DE

; ----------------------------------------------------------------------
; DATOS suelto_hacia_el_balon: Andar hacia el balon, en los dos ejes; nadie lo
;   llama
;   0x7545..0x7579  (52 bytes)
DATA_suelto_hacia_el_balon:
	defb 00eh,0feh,0ddh,0cbh,001h,0d6h,0cdh,024h,075h,038h,006h,00eh,002h,0ddh,0cbh,001h	; 7545  .......$u8......
	defb 096h,0ddh,071h,008h,0ddh,036h,009h,000h,0cdh,039h,075h,0c8h,0f5h,0cbh,03fh,0cbh	; 7555  ..q..6...9u...?.
	defb 03fh,0cbh,03fh,0cbh,03fh,0f6h,001h,04fh,0ddh,077h,009h,0f1h,0d0h,079h,0edh,044h	; 7565  ?.?.?..O.w...y.D
	defb 0ddh,077h,009h,0c9h	; 7575

; ======================================================================
; CODIGO 0x7579..0x759b  (34 bytes)
; ======================================================================


toca_por_x:		; Acarreo si se tocan a lo ancho
	ld l,(ix+00eh)		;7579   ; X
	ld h,(ix+00fh)		;757c   ; X, byte alto
	ld e,a			;757f   ; su ancho, a E
	ld d,000h		;7580   ; D a cero: solo cuenta E
	add hl,de			;7582   ; HL + DE
	ld e,(iy+00eh)		;7583   ; X
	ld d,(iy+00fh)		;7586   ; X, byte alto
	sbc hl,de		;7589   ; HL - DE
	jr c,toca_por_x_1		;758b   ; si: adelante, a 0x7599
	ld l,c			;758d
	ld h,000h		;758e
	add hl,de			;7590   ; HL + DE
	ld e,(ix+00eh)		;7591   ; X
	ld d,(ix+00fh)		;7594   ; X, byte alto
	sbc hl,de		;7597   ; HL - DE
toca_por_x_1:
	ccf			;7599   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;759a   ; sale con el acarreo del reves de toca_por_x

; ----------------------------------------------------------------------
; DATOS suelto_toca_por_y: Lo mismo que 0x7579, a lo alto; nadie lo llama
;   0x759b..0x75bd  (34 bytes)
DATA_suelto_toca_por_y:
	defb 0ddh,06eh,00ch,0ddh,066h,00dh,05fh,016h,000h,019h,0fdh,05eh,00ch,0fdh,056h,00dh	; 759b  .n..f._....^..V.
	defb 0edh,052h,038h,00ch,069h,026h,000h,019h,0ddh,05eh,00ch,0ddh,056h,00dh,0edh,052h	; 75ab  .R8.i&...^..V..R
	defb 03fh,0c9h	; 75bb

; ======================================================================
; CODIGO 0x75bd..0x762f  (114 bytes)
; ======================================================================


medidas_para_chocar:		; BC, las del tipo A
	ld l,a			;75bd
	ld h,000h		;75be   ; H a cero, para multiplicar solo L
	add hl,hl			;75c0   ; HL x 2, y ya esta
	ld bc,00be3h		;75c1   ; alto y ancho de cada tipo
	add hl,bc			;75c4   ; HL + alto y ancho de cada tipo
	ld c,(hl)			;75c5   ; C, de alto y ancho de cada tipo
	ld a,c			;75c6   ; alto y ancho de cada tipo, a A
	ld (08afdh),a		;75c7   ; guarda alto del que se mira
	inc hl			;75ca   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;75cb   ; B, de alto y ancho de cada tipo
	ld a,b			;75cc   ; alto y ancho de cada tipo, a A
	ld (08afeh),a		;75cd   ; guarda ancho del que se mira
	ret			;75d0   ; fin de medidas_para_chocar
tamano_del_tipo:		; Ancho y alto del tipo
	ld l,(ix+00bh)		;75d1   ; tipo
	ld h,000h		;75d4   ; H a cero, para multiplicar solo L
	add hl,hl			;75d6   ; x 2: tipo
	ld de,00be3h		;75d7   ; alto y ancho de cada tipo
	add hl,de			;75da   ; HL + alto y ancho de cada tipo
	ld a,(hl)			;75db   ; lee el byte que toca: alto del que se mira
	ld (08afdh),a		;75dc   ; guarda alto del que se mira
	inc hl			;75df   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;75e0   ; lee el byte que toca: ancho del que se mira
	ld (08afeh),a		;75e1   ; guarda ancho del que se mira
	ret			;75e4   ; fin de tamano_del_tipo
a_decimal:		; HL en cinco cifras
	or a			;75e5   ; sin acarreo
	ld d,0ffh		;75e6
	ld bc,02710h		;75e8   ; 10000: para restarlo
cifra_10000:		; Cuenta las decenas de mil
	inc d			;75eb
	sbc hl,bc		;75ec   ; HL - BC
	jr nc,cifra_10000		;75ee   ; no: cuenta las decenas de mil
	add hl,bc			;75f0   ; HL + BC
	or a			;75f1   ; sin acarreo
	ld bc,003e8h		;75f2   ; 1000: para restarlo
	ld e,0ffh		;75f5
cifra_1000:		; Cuenta los millares
	inc e			;75f7
	sbc hl,bc		;75f8   ; HL - BC
	jr nc,cifra_1000		;75fa   ; no: cuenta los millares
	add hl,bc			;75fc   ; HL + BC
	push de			;75fd   ; guarda DE: hace falta para otra cosa
	or a			;75fe   ; sin acarreo
	ld de,00064h		;75ff   ; 100: para restarlo
	ld b,0ffh		;7602
cifra_100:		; Cuenta las centenas
	inc b			;7604
	sbc hl,de		;7605   ; HL - DE
	jr nc,cifra_100		;7607   ; no: cuenta las centenas
	add hl,de			;7609   ; HL + DE
	or a			;760a   ; sin acarreo
	ld de,0000ah		;760b   ; 10: para restarlo
	ld c,0ffh		;760e
cifra_10:		; Cuenta las decenas; lo que queda son las unidades
	inc c			;7610
	sbc hl,de		;7611   ; HL - DE
	jr nc,cifra_10		;7613   ; no: cuenta las decenas
	add hl,de			;7615   ; HL + DE
	pop de			;7616   ; DE otra vez: el numero, en cinco cifras
	ld ix,08b06h		;7617   ; el numero, en cinco cifras
	ld (ix+000h),d		;761b   ; guarda decenas de mil
	ld (ix+001h),e		;761e   ; guarda millares
	ld (ix+002h),b		;7621   ; guarda centenas
	ld (ix+003h),c		;7624   ; guarda decenas
	ld (ix+004h),l		;7627   ; guarda unidades
	ld (ix+005h),0ffh		;762a   ; el final: 0xFF
	ret			;762e   ; fin de cifra_10

; ----------------------------------------------------------------------
; DATOS suelto_entre_ocho: HL entre ocho; nadie lo llama
;   0x762f..0x763c  (13 bytes)
DATA_suelto_entre_ocho:
	defb 0cbh,03ch,0cbh,01dh,0cbh,03ch,0cbh,01dh,0cbh,03ch,0cbh,01dh,0c9h	; 762f  .<...<...<...

; ======================================================================
; CODIGO 0x763c..0x76d1  (149 bytes)
; ======================================================================


multiplica:		; HL = A x DE
	push bc			;763c   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;763d   ; 0: a lo que se suma
	ld b,008h		;7640   ; 8 vueltas
multiplica_1:
	rra			;7642   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,multiplica_2		;7643   ; no: adelante, a 0x7646
	add hl,de			;7645   ; 0: a lo que se suma + DE
multiplica_2:
	rl e		;7646   ; E: a la izquierda, con el acarreo
	rl d		;7648   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;764a   ; repite desde 0x7642, 8 vueltas
	pop bc			;764c   ; BC otra vez, como en 0x763C
	ret			;764d   ; fin de multiplica
extiende:		; BC, C con su signo
	ld b,000h		;764e
	bit 7,c		;7650   ; bit 7 de C?
	ret z			;7652   ; sale de extiende si es cero
	dec b			;7653
	ret			;7654   ; fin de extiende
espera_o_disparo:		; C cincuentavos de segundo, o hasta el disparo
	ei			;7655   ; vuelven las interrupciones, y con ellas la musica
	xor a			;7656   ; A a cero, para cuadros que van pasando
	ld (08b05h),a		;7657   ; guarda cuadros que van pasando
espera_mientras:		; Un cuadro mas
	push bc			;765a   ; guarda BC mientras llama a lee_los_mandos
	call lee_los_mandos		;765b   ; los de los dos jugadores
	pop bc			;765e   ; BC otra vez: el mando del 1
	ld a,(08c34h)		;765f   ; el mando del 1
	bit 4,a		;7662   ; disparo?
	ret nz			;7664   ; sale de espera_mientras si no es cero: el mando del 1
	ld a,(08b05h)		;7665   ; cuadros que van pasando
	cp c			;7668   ; cuadros que van pasando, contra C
	jr c,espera_mientras		;7669   ; si: un cuadro mas
	ret			;766b   ; fin de espera_mientras
mueve_a_todos:		; Recorre las fichas y llama a la rutina de cada una
	ld ix,08c62h		;766c   ; la ficha del primero del equipo 1
mueve_uno_a_uno:		; Hasta el 0xFF del final
	ld a,(ix+000h)		;7670   ; marcas
	cp 0ffh		;7673   ; es 0xFF? (marcas)
	ret z			;7675   ; sale de mueve_uno_a_uno si es igual (marcas)
	bit 7,a		;7676   ; viva?
	jr z,mueve_uno_a_uno_1		;7678   ; no: adelante, a 0x768B
	push ix		;767a   ; guarda IX mientras llama a mueve_a_uno
	call mueve_a_uno		;767c   ; su rutina, y despues la de su estado
	pop ix		;767f   ; IX otra vez: se deja a medias la vuelta por las fichas
	ld hl,08af3h		;7681   ; se deja a medias la vuelta por las fichas
	bit 7,(hl)		;7684   ; bit 7 de se deja a medias la vuelta por las fichas?
	jr z,mueve_uno_a_uno_1		;7686   ; no: adelante, a 0x768B
	ld (hl),000h		;7688   ; 0, en se deja a medias la vuelta por las fichas
	ret			;768a   ; fin de mueve_uno_a_uno
mueve_uno_a_uno_1:
	ld de,00022h		;768b   ; 34: una fila mas, y vuelve las dos columnas
	add ix,de		;768e   ; IX, 34 mas: a lo que sigue
	jr mueve_uno_a_uno		;7690   ; hasta el 0xFF del final
mueve_a_uno:		; Su rutina, y despues la de su estado
	call datos_del_tipo		;7692   ; IY, los ocho bytes de su tipo
	inc iy		;7695   ; IY al byte siguiente: tipo
	inc iy		;7697   ; IY al byte siguiente: tipo
	ld a,(ix+00bh)		;7699   ; tipo
	push af			;769c   ; guarda A y banderas mientras llama a llama_a_su_rutina
	call llama_a_su_rutina		;769d   ; salta a la de IY
	pop af			;76a0   ; A y banderas otra vez: tipo
	cp (ix+00bh)		;76a1   ; tipo
	ret nz			;76a4   ; sale de mueve_a_uno si no es igual (tipo)
	ld a,(ix+003h)		;76a5   ; estado
	cp 0ffh		;76a8   ; es 0xFF? (estado)
	ret z			;76aa   ; sale de mueve_a_uno si es igual (estado)
a_su_estado:		; IY, la rutina de su estado, en la tabla del tipo
	push iy		;76ab   ; guarda IY mientras llama a salta_hl
	ld e,(iy+002h)		;76ad   ; las rutinas por estado
	ld d,(iy+003h)		;76b0   ; las rutinas por estado, byte alto
	ld l,a			;76b3   ; estado, a L
	ld h,000h		;76b4   ; H a cero, para multiplicar solo L
	add hl,hl			;76b6   ; x 2: las rutinas por estado, byte alto
	add hl,de			;76b7   ; HL + DE
	ld a,(hl)			;76b8   ; lee el byte que toca
	inc hl			;76b9   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;76ba
	ld l,a			;76bb
	call salta_hl		;76bc   ; jp
	pop iy		;76bf   ; IY otra vez, como en 0x76AB
	ret			;76c1   ; fin de a_su_estado
llama_a_su_rutina:		; Salta a la de IY
	push iy		;76c2   ; guarda IY mientras llama a salta_hl
	ld l,(iy+000h)		;76c4   ; la rutina de siempre
	ld h,(iy+001h)		;76c7   ; la rutina, byte alto
	call salta_hl		;76ca   ; jp
	pop iy		;76cd   ; IY otra vez, como en 0x76C2
	ret			;76cf   ; fin de llama_a_su_rutina
salta_hl:		; jp (hl)
	jp (hl)			;76d0   ; salta a donde diga HL

; ----------------------------------------------------------------------
; DATOS suelto_su_estado: Solo la rutina de su estado; nadie lo llama
;   0x76d1..0x76de  (13 bytes)
DATA_suelto_su_estado:
	defb 0cdh,036h,077h,0fdh,023h,0fdh,023h,0ddh,07eh,003h,0c3h,0abh,076h	; 76d1  .6w.#.#.~...v

; ======================================================================
; CODIGO 0x76de..0x7746  (104 bytes)
; ======================================================================


crea_el_balon:		; Su ficha
	ld iy,08e82h		;76de   ; la ficha del balon
	ld ix,00c01h		;76e2   ; la ficha del balon
	jp crea_ficha		;76e6   ; de los cinco bytes de IX
crea_desde:		; Las fichas de la lista, desde la numero A
	ld de,00022h		;76e9   ; lo que se multiplica: 0x0022
	call multiplica		;76ec   ; HL = A x DE
	ex de,hl			;76ef   ; HL pasa a DE: HL = A x DE
	ld iy,08c62h		;76f0   ; la ficha del primero del equipo 1
	add iy,de		;76f4   ; IY, 34 mas: a lo que sigue
	ld ix,(0776ch)		;76f6   ; la lista de fichas que se crea
crea_una_a_una:		; Hasta el 0xFF
	ld a,(ix+000h)		;76fa   ; tipo, o el final
	cp 0ffh		;76fd   ; es 0xFF? (tipo, o el final)
	ret z			;76ff   ; sale de crea_una_a_una si es igual (tipo, o el final)
	call crea_ficha		;7700   ; de los cinco bytes de IX
	ld de,00005h		;7703   ; 5: para sumarlo
	add ix,de		;7706   ; IX, 5 mas: a lo que sigue
	jr crea_una_a_una		;7708   ; hasta el 0xFF
crea_ficha:		; De los cinco bytes de IX
	ld a,(ix+000h)		;770a   ; tipo
	ld (iy+00bh),a		;770d   ; guarda tipo
	ld l,(ix+001h)		;7710   ; Y
	ld (iy+00ch),l		;7713   ; guarda Y
	ld h,(ix+002h)		;7716   ; Y, byte alto
	ld (iy+00dh),h		;7719   ; guarda Y, byte alto
	ld e,(ix+003h)		;771c   ; X
	ld (iy+00eh),e		;771f   ; guarda X
	ld d,(ix+004h)		;7722   ; X, byte alto
	ld (iy+00fh),d		;7725   ; guarda X, byte alto
	set 7,(iy+000h)		;7728   ; pone la marca: viva
	set 6,(iy+000h)		;772c   ; pone la marca: recien nacida
	ld bc,00022h		;7730   ; 34: una fila mas, y vuelve las dos columnas
	add iy,bc		;7733   ; IY, 34 mas: a lo que sigue
	ret			;7735   ; fin de crea_ficha
datos_del_tipo:		; IY, los ocho bytes de su tipo
	ld l,(ix+00bh)		;7736   ; tipo
	ld h,000h		;7739   ; H a cero, para multiplicar solo L
	add hl,hl			;773b   ; x 8: tipo
	add hl,hl			;773c   ; x 8: tipo
	add hl,hl			;773d   ; x 8: tipo
	ld iy,07f26h		;773e   ; los ocho bytes de cada tipo
	ex de,hl			;7742   ; HL pasa a DE: los ocho bytes de cada tipo
	add iy,de		;7743   ; IY + DE
	ret			;7745   ; fin de datos_del_tipo

; ----------------------------------------------------------------------
; DATOS suelto_ret_3: Un ret al que no llega nadie
;   0x7746..0x7747  (1 bytes)
DATA_suelto_ret_3:
	defb 0c9h	; 7746

; ----------------------------------------------------------------------
; DATOS ventana: Donde esta la ventana, y sus topes
;   0x7747..0x7762  (27 bytes)
DATA_ventana:
	defb 000h,080h,080h,040h,040h,000h,000h,000h,000h,082h,08eh,000h,000h,040h,001h,088h	; 7747  ...@@........@..
	defb 003h,0e8h,000h,090h,005h,0b0h,001h,001h,000h,001h,000h	; 7757  ...........

; ----------------------------------------------------------------------
; DATOS la_pista: Donde estan las listas de la pista
;   0x7762..0x7764  (2 bytes)
DATA_la_pista:
	defb 000h,06fh	; 7762

; ----------------------------------------------------------------------
; DATOS ventana_resto: Lo demas de la ventana, que no se usa
;   0x7764..0x776c  (8 bytes)
DATA_ventana_resto:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7764  ........

; ----------------------------------------------------------------------
; DATOS lista_de_fichas: La que se crea al empezar
;   0x776c..0x776e  (2 bytes)
DATA_lista_de_fichas:
	defb 006h,00ch	; 776c

; ----------------------------------------------------------------------
; DATOS ventana_en_la_pantalla: Donde cae, y sus medidas
;   0x776e..0x7778  (10 bytes)
DATA_ventana_en_la_pantalla:
	defb 000h,000h,000h,000h,020h,000h,000h,001h,0a0h,000h	; 776e  .... .....

; ======================================================================
; CODIGO 0x7778..0x7bfc  (1156 bytes)
; ======================================================================


mueve_y_pinta:		; Todas las fichas, la ventana y la pantalla
	call nadie_marcado		;7778   ; todavia no se sabe a quien lleva cada jugador
	call mueve_a_todos		;777b   ; recorre las fichas y llama a la rutina de cada una
	call nada_2		;777e   ; un ret
	call mueve_la_ventana		;7781   ; detras del balon
	jp cuadro_a_la_pantalla		;7784   ; de la memoria a la VRAM
mueve_la_ventana:		; Detras del balon
	ld iy,07747h		;7787   ; marcas de la ventana
	ld ix,(07750h)		;778b   ; a quien sigue la ventana: el balon
	call sitio_de_la_figura		;778f   ; su X y su Y en el cuadro
	call ventana_a_lo_ancho		;7792   ; con sus dos topes
	call ventana_a_lo_alto		;7795   ; con sus dos topes
	call pinta_el_cuadro		;7798   ; la pista, los jugadores y el aviso
	xor a			;779b   ; A a cero, para marca que nadie mira
	ld (08b31h),a		;779c   ; guarda marca que nadie mira
	ret			;779f   ; fin de mueve_la_ventana
ventana_a_lo_ancho:		; Con sus dos topes
	ld a,(07747h)		;77a0   ; marcas de la ventana
	and 080h		;77a3   ; marcas de la ventana: solo los bits de 0x80
	ret nz			;77a5   ; sale de ventana_a_lo_ancho si no es cero: marcas de la ventana
	ld de,(0774ch)		;77a6   ; X de la ventana
	ld hl,(08b33h)		;77aa   ; la X de lo que se pinta
	sbc hl,de		;77ad   ; la X de lo que se pinta - X de la ventana
	jp m,ventana_a_lo_ancho_2		;77af   ; el balon queda a la izquierda de donde se le quiere
	ld bc,(07748h)		;77b2   ; columna donde se quiere al balon
	ld b,000h		;77b6
	push hl			;77b8   ; guarda HL, que saldra en BC
	sbc hl,bc		;77b9   ; la X de lo que se pinta - BC
	pop bc			;77bb   ; BC, con lo que habia en HL
	ret z			;77bc   ; sale de ventana_a_lo_ancho si es cero
	jr c,ventana_a_lo_ancho_2		;77bd   ; si: adelante, a 0x77E9: quita el bit 4: marcas de la ventana
	ld l,c			;77bf
	ld h,b			;77c0
	res 5,(iy+000h)		;77c1   ; quita el bit 5: marcas de la ventana
	ld bc,(07749h)		;77c5   ; la columna, yendo a la izquierda
	ld b,000h		;77c9
	sbc hl,bc		;77cb   ; HL - BC
	ret c			;77cd   ; sale de ventana_a_lo_ancho si hay acarreo
	add hl,de			;77ce   ; HL + X de la ventana
	ex de,hl			;77cf   ; HL pasa a DE, y al reves
	ld hl,(0775ah)		;77d0   ; tope de la ventana por la derecha
	ld bc,(07774h)		;77d3   ; ancho de la ventana
	sbc hl,bc		;77d7   ; tope de la ventana por la derecha - ancho de la ventana
	push hl			;77d9   ; guarda HL: hace falta para otra cosa (pone el bit 5: marcas de la ventana)
	sbc hl,de		;77da   ; tope de la ventana por la derecha - X de la ventana
	pop hl			;77dc   ; HL otra vez: pone el bit 5: marcas de la ventana
	jr nc,ventana_a_lo_ancho_1		;77dd   ; no: adelante, a 0x77E4: X de la ventana
	ex de,hl			;77df   ; HL pasa a DE, y al reves
	set 5,(iy+000h)		;77e0   ; pone el bit 5: marcas de la ventana
ventana_a_lo_ancho_1:
	ld (0774ch),de		;77e4   ; guarda X de la ventana
	ret			;77e8   ; fin de ventana_a_lo_ancho
ventana_a_lo_ancho_2:
	res 4,(iy+000h)		;77e9   ; quita el bit 4: marcas de la ventana
	add hl,de			;77ed   ; la X de lo que se pinta + X de la ventana
	ex de,hl			;77ee   ; HL pasa a DE: quita el bit 4: marcas de la ventana
	ld hl,(07756h)		;77ef   ; tope de la ventana por la izquierda
	or a			;77f2   ; sin acarreo, para restar bien
	sbc hl,de		;77f3   ; tope de la ventana por la izquierda - la X de lo que se pinta
	jp m,ventana_a_lo_ancho_3		;77f5   ; no llega al tope: vale
	ld de,(07756h)		;77f8   ; tope de la ventana por la izquierda
	set 4,(iy+000h)		;77fc   ; pone el bit 4: marcas de la ventana
ventana_a_lo_ancho_3:
	ld (0774ch),de		;7800   ; guarda X de la ventana
	ret			;7804   ; fin de ventana_a_lo_ancho
ventana_a_lo_alto:		; Con sus dos topes
	ld a,(07747h)		;7805   ; marcas de la ventana
	and 040h		;7808   ; marcas de la ventana: solo los bits de 0x40
	ret nz			;780a   ; sale de ventana_a_lo_alto si no es cero: marcas de la ventana
	ld de,(0774eh)		;780b   ; Y de la ventana
	ld hl,(08b35h)		;780f   ; la Y de lo que se pinta
	sbc hl,de		;7812   ; la Y de lo que se pinta - Y de la ventana
	jp m,ventana_a_lo_alto_2		;7814   ; el balon queda por encima de donde se le quiere
	ld bc,(0774ah)		;7817   ; fila donde se quiere al balon
	ld b,000h		;781b
	push hl			;781d   ; guarda HL, que saldra en BC
	sbc hl,bc		;781e   ; la Y de lo que se pinta - BC
	pop bc			;7820   ; BC, con lo que habia en HL
	ret z			;7821   ; sale de ventana_a_lo_alto si es cero
	jr c,ventana_a_lo_alto_2		;7822   ; si: adelante, a 0x784E: quita el bit 3: marcas de la ventana
	ld l,c			;7824
	ld h,b			;7825
	res 2,(iy+000h)		;7826   ; quita el bit 2: marcas de la ventana
	ld bc,(0774bh)		;782a   ; la fila, yendo hacia arriba
	ld b,000h		;782e   ; 0 vueltas
	sbc hl,bc		;7830   ; HL - BC
	ret c			;7832   ; sale de ventana_a_lo_alto si hay acarreo: 0 vueltas
	add hl,de			;7833   ; HL + Y de la ventana
	ex de,hl			;7834   ; HL pasa a DE, y al reves
	ld hl,(0775ch)		;7835   ; tope de la ventana por abajo
	ld bc,(07776h)		;7838   ; alto de la ventana
	sbc hl,bc		;783c   ; tope de la ventana por abajo - alto de la ventana
	push hl			;783e   ; guarda HL: hace falta para otra cosa (pone el bit 2: marcas de la ventana)
	sbc hl,de		;783f   ; tope de la ventana por abajo - Y de la ventana
	pop hl			;7841   ; HL otra vez: pone el bit 2: marcas de la ventana
	jr nc,ventana_a_lo_alto_1		;7842   ; no: adelante, a 0x7849: Y de la ventana
	ex de,hl			;7844   ; HL pasa a DE, y al reves
	set 2,(iy+000h)		;7845   ; pone el bit 2: marcas de la ventana
ventana_a_lo_alto_1:
	ld (0774eh),de		;7849   ; guarda Y de la ventana
	ret			;784d   ; fin de ventana_a_lo_alto
ventana_a_lo_alto_2:
	res 3,(iy+000h)		;784e   ; quita el bit 3: marcas de la ventana
	add hl,de			;7852   ; la Y de lo que se pinta + Y de la ventana
	ex de,hl			;7853   ; HL pasa a DE: quita el bit 3: marcas de la ventana
	ld hl,(07758h)		;7854   ; tope de la ventana por arriba
	or a			;7857   ; marcas de la ventana: es cero?
	push hl			;7858   ; guarda HL: hace falta para otra cosa (no llega al tope: vale)
	sbc hl,de		;7859   ; tope de la ventana por arriba - la Y de lo que se pinta
	pop hl			;785b   ; HL otra vez: no llega al tope: vale
	jp m,ventana_a_lo_alto_3		;785c   ; no llega al tope: vale
	ld de,(07758h)		;785f   ; tope de la ventana por arriba
	set 3,(iy+000h)		;7863   ; pone el bit 3: marcas de la ventana
ventana_a_lo_alto_3:
	ld (0774eh),de		;7867   ; guarda Y de la ventana
	ret			;786b   ; fin de ventana_a_lo_alto
pinta_el_cuadro:		; La pista, los jugadores y el aviso
	call borra_el_cuadro		;786c   ; los puntos, a cero, y los colores, a rojo oscuro sobre negro
	ld a,(08c32h)		;786f   ; si ya se ve la pista
	or a			;7872   ; si ya se ve la pista: es cero?
	ret z			;7873   ; sale de pinta_el_cuadro si es cero: si ya se ve la pista
	call donde_mira_la_ventana		;7874   ; la X y la Y de su esquina
	xor a			;7877   ; A a cero, para va del reves
	ld (08b30h),a		;7878   ; guarda va del reves
	call pinta_la_pista		;787b   ; los trozos que se ven en esta parte
	call pinta_las_fichas		;787e   ; de atras adelante
	jp ensenia_el_aviso		;7881   ; el cartel pendiente, y espera
pinta_las_fichas:		; De atras adelante
	call donde_mira_la_ventana		;7884   ; la X y la Y de su esquina
	call ordena_por_y		;7887   ; hace la lista de los que hay, por la Y de los pies
	ld iy,08be7h		;788a   ; cuantos hay en la lista de pintar
	ld a,(iy+000h)		;788e   ; su ficha, o cuantos son
	or a			;7891   ; su ficha, o cuantos son: es cero?
	ret z			;7892   ; sale de pinta_las_fichas si es cero: su ficha, o cuantos son
	inc iy		;7893   ; IY al byte siguiente: su ficha, o cuantos son
	ld b,a			;7895   ; su ficha, o cuantos son, a B
pinta_uno_a_uno:		; Los de la lista
	push bc			;7896   ; guarda BC mientras llama a pinta_una_ficha
	push iy		;7897   ; guarda IY mientras llama a pinta_una_ficha
	ld e,(iy+000h)		;7899   ; su ficha, o cuantos son
	ld d,(iy+001h)		;789c   ; su ficha, byte alto
	ld ix,00000h		;789f
	add ix,de		;78a3   ; IX + DE
	call pinta_una_ficha		;78a5   ; con el color de su equipo, que cambia en la segunda parte
	pop iy		;78a8   ; IY otra vez, como en 0x7897
	ld bc,00004h		;78aa   ; 4: para sumarlo
	add iy,bc		;78ad   ; IY, 4 mas: a lo que sigue
	pop bc			;78af   ; BC otra vez, como en 0x7896
	djnz pinta_uno_a_uno		;78b0   ; repite desde 0x7896, B vueltas: su ficha, o cuantos son
	ret			;78b2   ; fin de pinta_uno_a_uno
ordena_por_y:		; Hace la lista de los que hay, por la Y de los pies
	ld ix,08c62h		;78b3   ; la ficha del primero del equipo 1
	xor a			;78b7   ; A a cero, para cuantos hay en la lista de pintar
	ld (08be7h),a		;78b8   ; guarda cuantos hay en la lista de pintar
ordena_por_y_1:
	ld a,(ix+000h)		;78bb   ; marcas
	cp 0ffh		;78be   ; es 0xFF? (marcas)
	ret z			;78c0   ; sale de ordena_por_y si es igual (marcas)
	bit 7,a		;78c1   ; viva?
	jr z,ordena_por_y_4		;78c3   ; no: adelante, a 0x78F1
	bit 2,a		;78c5   ; hay que quitarla?
	jr z,ordena_por_y_2		;78c7   ; no: adelante, a 0x78CF: pone la marca: recien nacida
	ld (ix+000h),000h		;78c9   ; marcas, a cero
	jr ordena_por_y_4		;78cd   ; adelante, a 0x78F1
ordena_por_y_2:
	set 6,(ix+000h)		;78cf   ; pone la marca: recien nacida
	call tamano_del_tipo		;78d3   ; ancho y alto del tipo
	ld de,(08afdh)		;78d6   ; alto del que se mira
	ld d,000h		;78da   ; D a cero: solo cuenta E
	ld h,d			;78dc   ; D a cero: solo cuenta E, a H
	ld l,(ix+012h)		;78dd   ; cuanto por delante se pinta
	bit 7,l		;78e0   ; bit 7 de cuanto por delante se pinta?
	jr z,ordena_por_y_3		;78e2   ; no: adelante, a 0x78E5: Y
	dec h			;78e4   ; D a cero: solo cuenta E - 1
ordena_por_y_3:
	add hl,de			;78e5   ; HL + DE
	ld e,(ix+00ch)		;78e6   ; Y
	ld d,(ix+00dh)		;78e9   ; Y, byte alto
	add hl,de			;78ec   ; HL + DE
	ex de,hl			;78ed   ; HL pasa a DE: Y, byte alto
	call mete_en_orden		;78ee   ; mete uno en su sitio de la lista
ordena_por_y_4:
	ld de,00022h		;78f1   ; 34: una fila mas, y vuelve las dos columnas
	add ix,de		;78f4   ; IX, 34 mas: a lo que sigue
	jr ordena_por_y_1		;78f6   ; atras, a 0x78BB: marcas
mete_en_orden:		; Mete uno en su sitio de la lista
	ld iy,08be7h		;78f8   ; cuantos hay en la lista de pintar
	ld a,(iy+000h)		;78fc   ; su ficha, o cuantos son
	inc iy		;78ff   ; IY al byte siguiente: la Y de sus pies
	or a			;7901   ; su ficha, o cuantos son: es cero?
	jr z,mete_en_orden_3		;7902   ; si: adelante, a 0x793A: la Y de sus pies
	ld b,a			;7904   ; su ficha, o cuantos son, a B
mete_en_orden_1:
	push bc			;7905   ; guarda BC: hace falta para otra cosa (la Y de sus pies)
	ld l,(iy+002h)		;7906   ; la Y de sus pies
	ld h,(iy+003h)		;7909   ; la Y de sus pies, byte alto
	or a			;790c   ; sin acarreo, para restar bien
	sbc hl,de		;790d   ; HL - DE
	jr nc,mete_en_orden_2		;790f   ; no: adelante, a 0x791B: cuantos hay en la lista de pintar
	ld bc,00004h		;7911   ; 4: para sumarlo
	add iy,bc		;7914   ; IY, 4 mas: a lo que sigue
	pop bc			;7916   ; BC otra vez, como en 0x7905
	djnz mete_en_orden_1		;7917   ; repite desde 0x7905, B vueltas: la Y de sus pies
	jr mete_en_orden_3		;7919   ; adelante, a 0x793A: la Y de sus pies
mete_en_orden_2:
	pop bc			;791b   ; saca BC, que se guardo antes de llegar aqui
	push iy		;791c   ; IY pasa a BC
	pop bc			;791e   ; y ya esta en BC
	push de			;791f   ; guarda DE: hace falta para otra cosa (cuantos hay en la lista de pintar)
	ld hl,(08be7h)		;7920   ; cuantos hay en la lista de pintar
	ld h,000h		;7923   ; H a cero, para multiplicar solo L
	add hl,hl			;7925   ; x 4: cuantos hay en la lista de pintar
	add hl,hl			;7926   ; x 4: cuantos hay en la lista de pintar
	ld de,08be8h		;7927   ; la lista de pintar
	add hl,de			;792a   ; HL + la lista de pintar
	push hl			;792b   ; guarda HL: hace falta para otra cosa
	sbc hl,bc		;792c   ; la lista de pintar - BC
	ld c,l			;792e   ; la lista de pintar, byte bajo, a C
	ld b,h			;792f   ; la lista de pintar, byte alto, a B
	pop hl			;7930   ; HL otra vez, como en 0x792B
	ld e,l			;7931
	ld d,h			;7932
	inc de			;7933   ; DE al byte siguiente, para la proxima
	inc de			;7934   ; DE al byte siguiente, para la proxima
	inc de			;7935   ; DE al byte siguiente, para la proxima
	dec hl			;7936   ; HL, al byte de antes
	lddr		;7937
	pop de			;7939   ; DE otra vez: la Y de sus pies
mete_en_orden_3:
	ld (iy+002h),e		;793a   ; guarda la Y de sus pies
	ld (iy+003h),d		;793d   ; guarda la Y de sus pies, byte alto
	push ix		;7940   ; IX pasa a DE
	pop de			;7942   ; y ya esta en DE
	ld (iy+000h),e		;7943   ; guarda su ficha, o cuantos son
	ld (iy+001h),d		;7946   ; guarda su ficha, byte alto
	ld hl,08be7h		;7949   ; cuantos hay en la lista de pintar
	inc (hl)			;794c   ; cuantos hay en la lista de pintar + 1
	ret			;794d   ; fin de mete_en_orden
pinta_una_ficha:		; Con el color de su equipo, que cambia en la segunda parte
	ld c,000h		;794e
	ld e,005h		;7950
	ld d,00ah		;7952
	ld a,(08ebbh)		;7954   ; que parte es
	cp 001h		;7957   ; que parte es: 1?
	jr z,pinta_una_ficha_1		;7959   ; si: adelante, a 0x795E: tipo
	ld e,c			;795b
	ld d,005h		;795c
pinta_una_ficha_1:
	ld a,(ix+00bh)		;795e   ; tipo
	cp d			;7961   ; tipo, contra D
	jr nc,pinta_una_ficha_2		;7962   ; no: adelante, a 0x7969: con que tinta va: 0 o 4
	cp e			;7964   ; tipo, contra E
	jr c,pinta_una_ficha_2		;7965   ; si: adelante, a 0x7969: con que tinta va: 0 o 4
	ld c,004h		;7967
pinta_una_ficha_2:
	ld a,c			;7969
	ld (08b32h),a		;796a   ; guarda con que tinta va: 0 o 4
	call sitio_de_la_figura		;796d   ; su X y su Y en el cuadro
	ld l,(ix+00bh)		;7970   ; tipo
	ld c,(ix+00ah)		;7973   ; postura
	call dibujo_de_la_ficha		;7976   ; HL, el de su tipo y su postura
	bit 7,b		;7979   ; bit 7 de B?
	jp z,pinta_un_dibujo		;797b   ; no: si cae dentro de la ventana
	res 7,b		;797e   ; quita el bit 7 de B
	ld a,b			;7980
	jp pinta_por_piezas		;7981   ; una figura hecha de varias
dibujo_de_la_ficha:		; HL, el de su tipo y su postura
	push hl			;7984   ; guarda HL mientras llama a postura_segun_direccion
	call postura_segun_direccion		;7985   ; suma 48, 96, 144 o 192 a la postura, segun hacia donde va
	pop hl			;7988   ; HL otra vez: va del reves
	xor a			;7989   ; A a cero, para va del reves
	ld (08b30h),a		;798a   ; guarda va del reves
	ld h,a			;798d
	add hl,hl			;798e   ; x 8: va del reves
	add hl,hl			;798f   ; x 8: va del reves
	add hl,hl			;7990   ; x 8: va del reves
	ld de,07f2ch		;7991   ; los ocho bytes de cada tipo, desde la tabla de posturas
	add hl,de			;7994   ; HL + los ocho bytes de cada tipo
	ld e,(hl)			;7995   ; E, byte bajo de la direccion leida
	inc hl			;7996   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;7997   ; D, byte alto de la direccion leida
	ld l,c			;7998
	ld h,a			;7999
	add hl,hl			;799a   ; x 2: D, byte alto de la direccion leida
	add hl,de			;799b   ; HL + DE
	ld a,(hl)			;799c   ; lee el byte que toca
	inc hl			;799d   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;799e
	ld l,a			;799f
	bit 7,h		;79a0   ; bit 7 de H?
	jr z,medidas_del_dibujo		;79a2   ; no: ancho, alto y si va sin mascara
	ld a,080h		;79a4   ; 0x80, para va del reves
	ld (08b30h),a		;79a6   ; guarda va del reves
	res 7,h		;79a9   ; quita el bit 7 de H
medidas_del_dibujo:		; Ancho, alto y si va sin mascara
	ld b,(hl)			;79ab
	inc hl			;79ac   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;79ad
	inc hl			;79ae   ; HL al byte siguiente, para la proxima
	bit 7,b		;79af   ; bit 7 de B?
	ret nz			;79b1   ; sale de medidas_del_dibujo si no es cero
	xor a			;79b2   ; A a cero, para si cada celda lleva su color
	ld (08adfh),a		;79b3   ; guarda si cada celda lleva su color
	bit 7,c		;79b6   ; bit 7 de C?
	jr z,medidas_del_dibujo_1		;79b8   ; no: adelante, a 0x79BC: si es de un trozo de pista
	ld a,010h		;79ba   ; 0x10, para si es de un trozo de pista
medidas_del_dibujo_1:
	ld (08adbh),a		;79bc   ; guarda si es de un trozo de pista
	res 7,c		;79bf   ; quita el bit 7 de C
	bit 6,b		;79c1   ; bit 6 de B?
	jr z,medidas_del_dibujo_3		;79c3   ; no: adelante, a 0x79E3: uno por tipo
	res 6,b		;79c5   ; quita el bit 6 de B
	push de			;79c7   ; guarda DE: hace falta para otra cosa
	ld e,(hl)			;79c8   ; E, byte bajo de la direccion leida
	inc hl			;79c9   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;79ca   ; D, byte alto: el color, o donde estan
	inc hl			;79cb   ; HL al byte siguiente, para la proxima
	bit 7,d		;79cc   ; bit 7 de D?
	jr nz,medidas_del_dibujo_2		;79ce   ; si: adelante, a 0x79DB: el color, o donde estan
	ld (08addh),de		;79d0   ; guarda el color, o donde estan
	ld a,0ffh		;79d4   ; 0xFF, para si cada celda lleva su color
	ld (08adfh),a		;79d6   ; guarda si cada celda lleva su color
	pop de			;79d9   ; DE otra vez, como en 0x79C7
	ret			;79da   ; fin de medidas_del_dibujo
medidas_del_dibujo_2:
	res 7,d		;79db   ; quita el bit 7 de D
	ld a,(de)			;79dd   ; lee el byte que toca: el color, o donde estan
	ld (08addh),a		;79de   ; guarda el color, o donde estan
	pop de			;79e1   ; saca DE, que se guardo antes de llegar aqui
	ret			;79e2   ; fin de medidas_del_dibujo
medidas_del_dibujo_3:
	push hl			;79e3   ; guarda HL mientras llama a color_de_la_ficha
	push de			;79e4   ; guarda DE mientras llama a color_de_la_ficha
	call color_de_la_ficha		;79e5   ; uno por tipo
	ld (08addh),a		;79e8   ; guarda el color, o donde estan
	pop de			;79eb   ; DE otra vez, como en 0x79E4
	pop hl			;79ec   ; HL otra vez, como en 0x79E3
	ret			;79ed   ; fin de medidas_del_dibujo
color_de_la_ficha:		; Uno por tipo
	ld l,(ix+00bh)		;79ee   ; tipo
	ld h,000h		;79f1
	ld de,081e0h		;79f3   ; el color de cada tipo
	add hl,de			;79f6   ; HL + el color de cada tipo
	ld a,(hl)			;79f7   ; lee el byte que toca
	ret			;79f8   ; fin de color_de_la_ficha
pinta_un_dibujo:		; Si cae dentro de la ventana
	call recorta_el_dibujo		;79f9   ; lo que cae dentro
	ret c			;79fc   ; sale de pinta_un_dibujo si recorta_el_dibujo vuelve con C
	res 6,(ix+000h)		;79fd   ; quita la marca: recien nacida
	bit 5,(ix+000h)		;7a01   ; no se pinta?
	ret nz			;7a05   ; si: sale de pinta_un_dibujo
	push hl			;7a06   ; guarda HL, que saldra en BC
	push de			;7a07   ; guarda DE mientras llama a desde_donde_se_ve
	call desde_donde_se_ve		;7a08   ; HL, lo que se salta del dibujo por estar fuera
	pop de			;7a0b   ; DE otra vez: ancho del dibujo, en medias columnas
	pop bc			;7a0c   ; BC, con lo que habia en HL
	add hl,bc			;7a0d   ; HL + BC
	ld bc,(08aech)		;7a0e   ; ancho del dibujo, en medias columnas
	ld a,(08b2eh)		;7a12   ; alto que se ve
	ld b,a			;7a15   ; alto que se ve, a B
	jp pinta_figura		;7a16   ; elige una de las ocho rutinas de pintar
recorta_el_dibujo:		; Lo que cae dentro; acarreo si nada
	ld a,b			;7a19
	ld (08aech),a		;7a1a   ; guarda ancho del dibujo, en medias columnas
	ld b,000h		;7a1d
	ld (08aeah),bc		;7a1f   ; guarda alto del dibujo
	ld c,a			;7a23
	sla c		;7a24   ; C: x 2
	rl b		;7a26   ; B: a la izquierda, con el acarreo
	sla c		;7a28   ; C: x 2
	rl b		;7a2a   ; B: a la izquierda, con el acarreo
	ld (08ae8h),bc		;7a2c   ; guarda ancho del dibujo, en puntos
	push hl			;7a30   ; guarda HL mientras llama a recorta_a_la_ventana y dir_cuadro
	call recorta_a_la_ventana		;7a31   ; por los cuatro lados
	jr c,recorta_el_dibujo_1		;7a34   ; si: adelante, a 0x7A44
	ld a,(08b2ah)		;7a36   ; linea donde se pinta
	ld b,a			;7a39   ; linea donde se pinta, a B
	ld a,(08b28h)		;7a3a   ; columna donde se pinta, en puntos
	ld c,a			;7a3d   ; columna donde se pinta, en puntos, a C
	call dir_cuadro		;7a3e   ; DE, la direccion en el cuadro
	pop hl			;7a41   ; HL otra vez, como en 0x7A30
	or a			;7a42   ; sin acarreo; Z si A es cero
	ret			;7a43   ; fin de recorta_el_dibujo
recorta_el_dibujo_1:
	pop hl			;7a44   ; saca HL, que se guardo antes de llegar aqui
	scf			;7a45   ; acarreo: recorta_el_dibujo dice que no
	ret			;7a46   ; sale con acarreo de recorta_el_dibujo
pinta_por_piezas:		; Una figura hecha de varias
	dec hl			;7a47   ; HL, al byte de antes
	push hl			;7a48   ; HL pasa a IY
	pop iy		;7a49   ; y ya esta en IY
	ld l,(iy+000h)		;7a4b   ; Y de la pieza
	ld h,(iy+001h)		;7a4e   ; X de la pieza
	ld b,a			;7a51
	push hl			;7a52   ; HL pasa a IY
	pop iy		;7a53   ; y ya esta en IY
	ld a,(08b30h)		;7a55   ; va del reves
pinta_partes_1:		; Una a una
	push bc			;7a58   ; guarda BC mientras llama a x_en_cuartos y medidas_del_dibujo
	push iy		;7a59   ; guarda IY mientras llama a x_en_cuartos y medidas_del_dibujo
	push ix		;7a5b   ; guarda IX mientras llama a x_en_cuartos y medidas_del_dibujo
	push af			;7a5d   ; guarda A y banderas mientras llama a x_en_cuartos y medidas_del_dibujo
	ld c,(iy+001h)		;7a5e   ; X de la pieza
	ld e,a			;7a61
	or a			;7a62   ; A es cero?
	jr z,pinta_partes_1_1		;7a63   ; si: adelante, a 0x7A68: Y de la pieza
	ld c,(iy+002h)		;7a65   ; X de la pieza, del reves
pinta_partes_1_1:
	ld a,(iy+000h)		;7a68   ; Y de la pieza
	push bc			;7a6b   ; guarda BC: hace falta para otra cosa
	ld c,a			;7a6c   ; Y de la pieza, a C
	ld b,000h		;7a6d   ; B a cero: solo cuenta C
	and 080h		;7a6f   ; Y de la pieza: solo los bits de 0x80
	jr z,pinta_partes_1_2		;7a71   ; si: adelante, a 0x7A74: Y
	dec b			;7a73   ; B a cero: solo cuenta C - 1
pinta_partes_1_2:
	ld l,(ix+00ch)		;7a74   ; Y
	ld h,(ix+00dh)		;7a77   ; Y, byte alto
	add hl,bc			;7a7a   ; HL + BC
	ld (08b35h),hl		;7a7b   ; guarda la Y de lo que se pinta
	pop bc			;7a7e   ; BC otra vez, como en 0x7A6B
	ld b,000h		;7a7f
	bit 7,c		;7a81   ; bit 7 de C?
	jr z,pinta_partes_1_3		;7a83   ; no: adelante, a 0x7A86: la X, de cuatro en cuatro puntos
	dec b			;7a85
pinta_partes_1_3:
	call x_en_cuartos		;7a86   ; la X, de cuatro en cuatro puntos
	add hl,bc			;7a89   ; HL + BC
	ld (08b33h),hl		;7a8a   ; guarda la X de lo que se pinta
	ld l,(iy+003h)		;7a8d   ; su dibujo
	ld h,(iy+004h)		;7a90   ; su dibujo, byte alto
	ld a,e			;7a93
	xor h			;7a94   ; A, comparado, bit a bit, con su dibujo, byte alto
	and 080h		;7a95   ; A: solo los bits de 0x80
	ld (08b30h),a		;7a97   ; guarda va del reves
	res 7,h		;7a9a   ; quita el bit 7 de su dibujo, byte alto
	call medidas_del_dibujo		;7a9c   ; ancho, alto y si va sin mascara
	call pinta_un_dibujo		;7a9f   ; si cae dentro de la ventana
	pop af			;7aa2   ; A y banderas otra vez, como en 0x7A5D
	pop ix		;7aa3   ; IX otra vez, como en 0x7A5B
	pop iy		;7aa5   ; IY otra vez, como en 0x7A59
	ld de,00005h		;7aa7   ; 5: para sumarlo
	add iy,de		;7aaa   ; IY, 5 mas: a lo que sigue
	pop bc			;7aac   ; BC otra vez, como en 0x7A58
	djnz pinta_partes_1		;7aad   ; repite desde 0x7A58, B vueltas: X de la pieza
	ret			;7aaf   ; fin de pinta_partes_1
sitio_de_la_figura:		; Su X y su Y en el cuadro
	ld l,(ix+00ch)		;7ab0   ; Y
	ld h,(ix+00dh)		;7ab3   ; Y, byte alto
	ld (08b35h),hl		;7ab6   ; guarda la Y de lo que se pinta
x_en_cuartos:		; La X, de cuatro en cuatro puntos
	ld l,(ix+00eh)		;7ab9   ; X
	ld h,(ix+00fh)		;7abc   ; X, byte alto
	ld (08b33h),hl		;7abf   ; guarda la X de lo que se pinta
	ret			;7ac2   ; fin de x_en_cuartos
recorta_a_la_ventana:		; Por los cuatro lados
	ld a,(08b33h)		;7ac3   ; la X de lo que se pinta
	and 0fch		;7ac6   ; la X de lo que se pinta: solo los bits de 0xFC
	ld (08b33h),a		;7ac8   ; guarda la X de lo que se pinta
	ld hl,00000h		;7acb
	ld (08ae0h),hl		;7ace   ; guarda puntos que se quedan fuera por la izquierda
	ld (08ae2h),hl		;7ad1   ; guarda lineas que se quedan fuera por arriba
	call recorta_a_lo_ancho		;7ad4   ; por la izquierda y la derecha
	ret c			;7ad7   ; sale de recorta_a_la_ventana si recorta_a_lo_ancho vuelve con C
	jr recorta_a_lo_alto		;7ad8   ; por arriba y por abajo
recorta_a_lo_ancho:		; Por la izquierda y la derecha
	ld hl,(08b33h)		;7ada   ; la X de lo que se pinta
	ld de,(08b1ch)		;7add   ; X de la esquina de la ventana
	xor a			;7ae1   ; A a cero, y sin acarreo
	sbc hl,de		;7ae2   ; la X de lo que se pinta - X de la esquina de la ventana
	jp p,recorta_a_lo_ancho_1		;7ae4   ; empieza dentro: mira la derecha
	ld de,(08ae8h)		;7ae7   ; ancho del dibujo, en puntos
	add hl,de			;7aeb   ; la X de lo que se pinta + ancho del dibujo, en puntos
	ccf			;7aec   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;7aed   ; sale de recorta_a_lo_ancho si hay acarreo
	ld a,l			;7aee   ; la X de lo que se pinta, byte bajo, a A
	or h			;7aef   ; la X de lo que se pinta, byte bajo, junto con la X de lo que se pinta, byte alto
	scf			;7af0   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;7af1   ; sale de recorta_a_lo_ancho si es cero
	ld bc,00000h		;7af2
	ld (08b28h),bc		;7af5   ; guarda columna donde se pinta, en puntos
	ld (08b2ch),hl		;7af9   ; guarda ancho que se ve
	ex de,hl			;7afc   ; HL pasa a DE: la X de lo que se pinta
	or a			;7afd   ; sin acarreo, para restar bien
	sbc hl,de		;7afe   ; ancho del dibujo, en puntos - la X de lo que se pinta
	ld (08ae0h),hl		;7b00   ; guarda puntos que se quedan fuera por la izquierda
	ret			;7b03   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_1:
	ex de,hl			;7b04   ; HL pasa a DE, y al reves
	ld hl,(07774h)		;7b05   ; ancho de la ventana
	or a			;7b08   ; sin acarreo, para restar bien
	sbc hl,de		;7b09   ; ancho de la ventana - la X de lo que se pinta
	ret c			;7b0b   ; sale de recorta_a_lo_ancho si hay acarreo
	scf			;7b0c   ; acarreo: recorta_a_lo_ancho dice que no
	ret z			;7b0d   ; sale de recorta_a_lo_ancho si es cero
	ld (08b28h),de		;7b0e   ; guarda columna donde se pinta, en puntos
	ld (08b2ch),hl		;7b12   ; guarda ancho que se ve
	ld de,(08ae8h)		;7b15   ; ancho del dibujo, en puntos
	or a			;7b19   ; sin acarreo, para restar bien
	sbc hl,de		;7b1a   ; ancho de la ventana - ancho del dibujo, en puntos
	jr c,recorta_a_lo_ancho_2		;7b1c   ; si: adelante, a 0x7B23
	ld (08b2ch),de		;7b1e   ; guarda ancho que se ve
	ret			;7b22   ; fin de recorta_a_lo_ancho
recorta_a_lo_ancho_2:
	or a			;7b23   ; sin acarreo; Z si A es cero
	ret			;7b24   ; fin de recorta_a_lo_ancho
recorta_a_lo_alto:		; Por arriba y por abajo
	ld hl,(08b35h)		;7b25   ; la Y de lo que se pinta
	ld de,(08b1eh)		;7b28   ; Y de la esquina de la ventana
	xor a			;7b2c   ; A a cero, y sin acarreo
	sbc hl,de		;7b2d   ; la Y de lo que se pinta - Y de la esquina de la ventana
	jp p,recorta_a_lo_alto_1		;7b2f   ; empieza dentro: mira lo de abajo
	ld de,(08aeah)		;7b32   ; alto del dibujo
	add hl,de			;7b36   ; la Y de lo que se pinta + alto del dibujo
	ccf			;7b37   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;7b38   ; sale de recorta_a_lo_alto si hay acarreo
	ld a,l			;7b39   ; la Y de lo que se pinta, byte bajo, a A
	or h			;7b3a   ; la Y de lo que se pinta, byte bajo, junto con la Y de lo que se pinta, byte alto
	scf			;7b3b   ; acarreo: recorta_a_lo_alto dice que no
	ret z			;7b3c   ; sale de recorta_a_lo_alto si es cero
	ld bc,00000h		;7b3d
	ld (08b2ah),bc		;7b40   ; guarda linea donde se pinta
	ld (08b2eh),hl		;7b44   ; guarda alto que se ve
	ex de,hl			;7b47   ; HL pasa a DE: la Y de lo que se pinta
	or a			;7b48   ; sin acarreo, para restar bien
	sbc hl,de		;7b49   ; alto del dibujo - la Y de lo que se pinta
	ld (08ae2h),hl		;7b4b   ; guarda lineas que se quedan fuera por arriba
	ret			;7b4e   ; fin de recorta_a_lo_alto
recorta_a_lo_alto_1:
	ex de,hl			;7b4f   ; HL pasa a DE, y al reves
	ld hl,(07776h)		;7b50   ; alto de la ventana
	or a			;7b53   ; sin acarreo, para restar bien
	sbc hl,de		;7b54   ; alto de la ventana - la Y de lo que se pinta
	ret c			;7b56   ; sale de recorta_a_lo_alto si hay acarreo
	scf			;7b57   ; acarreo: recorta_a_lo_alto dice que no
	ret z			;7b58   ; sale de recorta_a_lo_alto si es cero
	ld (08b2ah),de		;7b59   ; guarda linea donde se pinta
	ld (08b2eh),hl		;7b5d   ; guarda alto que se ve
	ld de,(08aeah)		;7b60   ; alto del dibujo
	xor a			;7b64   ; A a cero, y sin acarreo
	sbc hl,de		;7b65   ; alto de la ventana - alto del dibujo
	jr c,recorta_a_lo_alto_2		;7b67   ; si: adelante, a 0x7B6E
	ld (08b2eh),de		;7b69   ; guarda alto que se ve
	ret			;7b6d   ; fin de recorta_a_lo_alto
recorta_a_lo_alto_2:
	or a			;7b6e   ; sin acarreo; Z si A es cero
	ret			;7b6f   ; fin de recorta_a_lo_alto
donde_mira_la_ventana:		; La X y la Y de su esquina
	ld hl,(0774eh)		;7b70   ; Y de la ventana
	ld (08b1eh),hl		;7b73   ; guarda Y de la esquina de la ventana
	ld hl,(0774ch)		;7b76   ; X de la ventana
	ld a,l			;7b79   ; X de la ventana, byte bajo, a A
	and 0fch		;7b7a   ; X de la ventana, byte bajo: solo los bits de 0xFC
	ld l,a			;7b7c   ; X de la ventana, byte bajo, a L
	ld (08b1ch),hl		;7b7d   ; guarda X de la esquina de la ventana
	ret			;7b80   ; fin de donde_mira_la_ventana
cuadro_a_la_pantalla:		; De la memoria a la VRAM
	di			;7b81   ; sin interrupciones mientras: columna de la ventana en la pantalla
	ld bc,(07770h)		;7b82   ; columna de la ventana en la pantalla
	ld a,(07772h)		;7b86   ; linea de la ventana en la pantalla
	ld b,a			;7b89   ; linea de la ventana en la pantalla, a B
	call dir_vram		;7b8a   ; DE, la direccion de B y C en la pantalla
	ld hl,0a000h		;7b8d   ; el cuadro
	ld a,(07776h)		;7b90   ; alto de la ventana
	srl a		;7b93   ; entre 8: alto de la ventana
	srl a		;7b95   ; entre 8: alto de la ventana
	srl a		;7b97   ; entre 8: alto de la ventana
	ld b,a			;7b99   ; alto de la ventana, a B
cuadro_a_la_pantalla_1:
	push bc			;7b9a   ; guarda BC: hace falta para otra cosa (al VDP)
	push hl			;7b9b   ; guarda HL: hace falta para otra cosa (al VDP)
	ld a,e			;7b9c   ; la direccion de la VRAM, byte bajo
	out (099h),a		;7b9d   ; al VDP
	ld a,d			;7b9f   ; la direccion de la VRAM, byte alto
	and 03fh		;7ba0   ; solo 14 bits de direccion
	or 040h		;7ba2   ; bit 6: es para escribir
	out (099h),a		;7ba4   ; al VDP
	ld bc,00020h		;7ba6   ; 32: una fila del mapa mas abajo
	ld a,c			;7ba9   ; 32: una fila del mapa mas abajo, byte bajo, a A
cuadro_a_la_pantalla_2:
	ex af,af'			;7baa   ; guarda A en el otro juego: a la VRAM
	push hl			;7bab   ; guarda HL: hace falta para otra cosa (a la VRAM)
	ld a,(hl)			;7bac   ; lee el cuadro
	out (098h),a		;7bad   ; a la VRAM
	add hl,bc			;7baf   ; el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7bb0   ; lee el cuadro
	out (098h),a		;7bb1   ; a la VRAM
	add hl,bc			;7bb3   ; el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7bb4   ; lee el cuadro
	out (098h),a		;7bb5   ; a la VRAM
	add hl,bc			;7bb7   ; el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7bb8   ; lee el cuadro
	out (098h),a		;7bb9   ; a la VRAM
	add hl,bc			;7bbb   ; el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7bbc   ; lee el cuadro
	out (098h),a		;7bbd   ; a la VRAM
	add hl,bc			;7bbf   ; el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7bc0   ; lee el cuadro
	out (098h),a		;7bc1   ; a la VRAM
	add hl,bc			;7bc3   ; el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7bc4   ; lee el cuadro
	out (098h),a		;7bc5   ; a la VRAM
	add hl,bc			;7bc7   ; el cuadro + 32: una fila del mapa mas abajo
	ld a,(hl)			;7bc8   ; lee el cuadro
	out (098h),a		;7bc9   ; a la VRAM
	pop hl			;7bcb   ; HL otra vez, como en 0x7BAB
	inc hl			;7bcc   ; HL al byte siguiente, para la proxima
	ex af,af'			;7bcd   ; recupera el A guardado
	dec a			;7bce   ; 32: una fila del mapa mas abajo, byte bajo - 1
	jr nz,cuadro_a_la_pantalla_2		;7bcf   ; no: atras, a 0x7BAA: a la VRAM
	pop hl			;7bd1   ; HL otra vez, como en 0x7B9B
	inc h			;7bd2
	inc d			;7bd3   ; direccion de la VRAM, byte alto + 1
	pop bc			;7bd4   ; BC otra vez, como en 0x7B9A
	djnz cuadro_a_la_pantalla_1		;7bd5   ; repite desde 0x7B9A, B vueltas: al VDP
	ei			;7bd7   ; vuelven las interrupciones, y con ellas la musica
	ret			;7bd8   ; fin de cuadro_a_la_pantalla
dir_cuadro:		; DE, la direccion en el cuadro
	xor a			;7bd9   ; A a cero, para si cae en media columna
	ld e,a			;7bda
	srl c		;7bdb   ; C: entre 2
	srl c		;7bdd   ; C: entre 2
	srl c		;7bdf   ; C: entre 2
	adc a,000h		;7be1   ; A + 0, con el acarreo
	ld (08adah),a		;7be3   ; guarda si cae en media columna
	ld a,b			;7be6
	srl a		;7be7   ; A: entre 2
	rr e		;7be9   ; E: a la derecha, con el acarreo
	srl a		;7beb   ; A: entre 2
	rr e		;7bed   ; E: a la derecha, con el acarreo
	srl a		;7bef   ; A: entre 2
	rr e		;7bf1   ; E: a la derecha, con el acarreo
	ld hl,(00121h)		;7bf3   ; donde se monta la pantalla
	add a,h			;7bf6   ; A + donde se monta la pantalla, byte alto
	ld d,a			;7bf7
	ld a,c			;7bf8
	add a,e			;7bf9
	ld e,a			;7bfa
	ret			;7bfb   ; fin de dir_cuadro

; ----------------------------------------------------------------------
; DATOS suelto_en_la_ventana: Sumar el sitio de la ventana; nadie lo llama
;   0x7bfc..0x7c06  (10 bytes)
DATA_suelto_en_la_ventana:
	defb 03ah,070h,077h,081h,04fh,03ah,072h,077h,080h,047h	; 7bfc  :pw.O:rw.G

; ======================================================================
; CODIGO 0x7c06..0x7c26  (32 bytes)
; ======================================================================


dir_vram:		; DE, la direccion de B y C en la pantalla
	xor a			;7c06   ; A a cero, para si cae en media columna
	srl c		;7c07   ; C: entre 2
	srl c		;7c09   ; C: entre 2
	srl c		;7c0b   ; C: entre 2
	sbc a,a			;7c0d
	ld (08adah),a		;7c0e   ; guarda si cae en media columna
	ld a,b			;7c11
	and 007h		;7c12   ; A: solo los bits de 7
	sla c		;7c14   ; C: x 2
	sla c		;7c16   ; C: x 2
	sla c		;7c18   ; C: x 2
	add a,c			;7c1a
	ld e,a			;7c1b
	ld a,b			;7c1c
	rra			;7c1d   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;7c1e   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;7c1f   ; A: a la derecha: el bit 0 sale al acarreo
	and 01fh		;7c20   ; A: solo los bits de 0x1F
	ld d,a			;7c22
	ret			;7c23   ; fin de dir_vram
dir_color_cuadro:		; DE, la direccion en los colores del cuadro
	jr $+13		;7c24   ; adelante, a 0x7C31: los colores del cuadro

; ----------------------------------------------------------------------
; DATOS suelto_salto: Un salto a lo que sigue
;   0x7c26..0x7c28  (2 bytes)
DATA_suelto_salto:
	defb 018h,000h	; 7c26

; ======================================================================
; CODIGO 0x7c28..0x7d20  (248 bytes)
; ======================================================================


dir_color:		; DE, la direccion de B y C en los colores
	call dir_vram		;7c28   ; DE, la direccion de B y C en la pantalla
	ld hl,02000h		;7c2b   ; 0x2000: a lo que se suma
	add hl,de			;7c2e   ; 0x2000: a lo que se suma + direccion de la VRAM
	ex de,hl			;7c2f   ; HL pasa a DE, y al reves
	ret			;7c30   ; fin de dir_color
dir_color_1:
	ld de,084e8h		;7c31   ; los colores del cuadro
	srl c		;7c34   ; entre 8: los colores del cuadro
	srl c		;7c36   ; entre 8: los colores del cuadro
	srl c		;7c38   ; entre 8: los colores del cuadro
	ld a,b			;7c3a
	and 0f8h		;7c3b   ; A: solo los bits de 0xF8
	ld l,a			;7c3d
	ld h,000h		;7c3e   ; H a cero, para multiplicar solo L
	add hl,hl			;7c40   ; HL x 2, y quedan 1
	add hl,hl			;7c41   ; HL x 2, y ya esta
	add hl,de			;7c42   ; HL + los colores del cuadro
	ld e,c			;7c43
	ld b,000h		;7c44   ; B a cero: solo cuenta C
	add hl,bc			;7c46   ; los colores del cuadro + BC
	ex de,hl			;7c47   ; HL pasa a DE, y al reves
	ret			;7c48   ; fin de dir_color
desde_donde_se_ve:		; HL, lo que se salta del dibujo por estar fuera
	ld a,(08adbh)		;7c49   ; si es de un trozo de pista
	bit 4,a		;7c4c   ; bit 4 de si es de un trozo de pista?
	jr nz,desde_donde_se_ve_3		;7c4e   ; si: adelante, a 0x7C89: lineas que se quedan fuera por arriba
	ld hl,00000h		;7c50
	ld de,(08ae2h)		;7c53   ; lineas que se quedan fuera por arriba
	or a			;7c57   ; sin acarreo, para restar bien
	sbc hl,de		;7c58   ; HL - lineas que se quedan fuera por arriba
	jr z,desde_donde_se_ve_1		;7c5a   ; si: adelante, a 0x7C62: ancho que se ve
	ld a,(08aech)		;7c5c   ; ancho del dibujo, en medias columnas
	call multiplica		;7c5f   ; HL = A x DE
desde_donde_se_ve_1:
	ld a,(08b2ch)		;7c62   ; ancho que se ve
	srl a		;7c65   ; entre 4: ancho que se ve
	srl a		;7c67   ; entre 4: ancho que se ve
	ld (08b2ch),a		;7c69   ; guarda ancho que se ve
	ld de,(08ae0h)		;7c6c   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;7c70   ; D a cero: solo cuenta E
	srl e		;7c72   ; E: entre 2
	srl e		;7c74   ; E: entre 2
	ld a,(08b30h)		;7c76   ; va del reves
	and 080h		;7c79   ; va del reves: solo los bits de 0x80
	jr nz,desde_donde_se_ve_2		;7c7b   ; no: adelante, a 0x7C7F: ancho del dibujo, en medias columnas
	add hl,de			;7c7d   ; el producto + DE
	ret			;7c7e   ; fin de desde_donde_se_ve
desde_donde_se_ve_2:
	ld bc,(08aech)		;7c7f   ; ancho del dibujo, en medias columnas
	ld b,d			;7c83   ; D a cero: solo cuenta E, a B
	dec c			;7c84
	add hl,bc			;7c85   ; el producto + BC
	sbc hl,de		;7c86   ; el producto - DE
	ret			;7c88   ; fin de desde_donde_se_ve
desde_donde_se_ve_3:
	ld hl,00000h		;7c89
	ld de,(08ae2h)		;7c8c   ; lineas que se quedan fuera por arriba
	or a			;7c90   ; sin acarreo, para restar bien
	sbc hl,de		;7c91   ; HL - lineas que se quedan fuera por arriba
	jr z,desde_donde_se_ve_4		;7c93   ; si: adelante, a 0x7C9D: ancho que se ve
	ld a,(08aech)		;7c95   ; ancho del dibujo, en medias columnas
	srl a		;7c98   ; entre 2: ancho del dibujo, en medias columnas
	call multiplica		;7c9a   ; HL = A x DE
desde_donde_se_ve_4:
	ld a,(08b2ch)		;7c9d   ; ancho que se ve
	srl a		;7ca0   ; entre 4: ancho que se ve
	srl a		;7ca2   ; entre 4: ancho que se ve
	ld (08b2ch),a		;7ca4   ; guarda ancho que se ve
	xor a			;7ca7   ; A a cero, y sin acarreo
	ld de,(08ae0h)		;7ca8   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;7cac
	srl e		;7cae   ; E: entre 2
	srl e		;7cb0   ; E: entre 2
	srl e		;7cb2   ; E: entre 2
	adc a,000h		;7cb4   ; A + 0, con el acarreo
	ld (08adch),a		;7cb6   ; guarda si empieza en media columna
	ld a,(08b30h)		;7cb9   ; va del reves
	and 080h		;7cbc   ; va del reves: solo los bits de 0x80
	jr nz,desde_donde_se_ve_5		;7cbe   ; no: adelante, a 0x7CC2: ancho del dibujo, en medias columnas
	add hl,de			;7cc0   ; el producto + DE
	ret			;7cc1   ; fin de desde_donde_se_ve
desde_donde_se_ve_5:
	ld bc,(08aech)		;7cc2   ; ancho del dibujo, en medias columnas
	srl c		;7cc6   ; entre 2: ancho del dibujo, en medias columnas
	ld b,d			;7cc8
	dec c			;7cc9
	add hl,bc			;7cca   ; el producto + BC
	sbc hl,de		;7ccb   ; el producto - DE
	ret			;7ccd   ; fin de desde_donde_se_ve
desde_donde_el_color:		; Lo mismo, para los colores
	ld a,(08b2ah)		;7cce   ; linea donde se pinta
	ld b,a			;7cd1   ; linea donde se pinta, a B
	ld a,(08b28h)		;7cd2   ; columna donde se pinta, en puntos
	ld c,a			;7cd5   ; columna donde se pinta, en puntos, a C
	call dir_color_cuadro		;7cd6   ; DE, la direccion en los colores del cuadro
	ld (08ad8h),de		;7cd9   ; guarda donde van los colores en el cuadro
	ld a,(08adfh)		;7cdd   ; si cada celda lleva su color
	or a			;7ce0   ; si cada celda lleva su color: es cero?
	ret z			;7ce1   ; sale de desde_donde_el_color si es cero: si cada celda lleva su color
	ld hl,00000h		;7ce2
	ld de,(08ae2h)		;7ce5   ; lineas que se quedan fuera por arriba
	srl e		;7ce9   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	srl e		;7ceb   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	srl e		;7ced   ; lineas que se quedan fuera por arriba, byte bajo: entre 2
	or a			;7cef   ; sin acarreo, para restar bien
	sbc hl,de		;7cf0   ; HL - lineas que se quedan fuera por arriba
	jr z,desde_donde_el_color_1		;7cf2   ; si: adelante, a 0x7CFC: lo que se salta de los colores
	ld a,(08aech)		;7cf4   ; ancho del dibujo, en medias columnas
	srl a		;7cf7   ; entre 2: ancho del dibujo, en medias columnas
	call multiplica		;7cf9   ; HL = A x DE
desde_donde_el_color_1:
	ld (08ae4h),hl		;7cfc   ; guarda lo que se salta de los colores
	ld de,(08ae0h)		;7cff   ; puntos que se quedan fuera por la izquierda
	ld d,000h		;7d03   ; D a cero: solo cuenta E
	srl e		;7d05   ; E: entre 2
	srl e		;7d07   ; E: entre 2
	srl e		;7d09   ; E: entre 2
	ld a,(08b30h)		;7d0b   ; va del reves
	and 080h		;7d0e   ; va del reves: solo los bits de 0x80
	jr nz,desde_donde_el_color_2		;7d10   ; no: adelante, a 0x7D14: ancho del dibujo, en medias columnas
	add hl,de			;7d12   ; el producto + DE
	ret			;7d13   ; fin de desde_donde_el_color
desde_donde_el_color_2:
	ld bc,(08aech)		;7d14   ; ancho del dibujo, en medias columnas
	srl c		;7d18   ; entre 2: ancho del dibujo, en medias columnas
	ld b,d			;7d1a   ; D a cero: solo cuenta E, a B
	dec c			;7d1b
	add hl,bc			;7d1c   ; el producto + BC
	sbc hl,de		;7d1d   ; el producto - DE
	ret			;7d1f   ; fin de desde_donde_el_color

; ----------------------------------------------------------------------
; DATOS pintores: Las ocho rutinas de pintar: del derecho o del reves, un
;   equipo u otro, y desde que media columna
;   0x7d20..0x7d30  (16 bytes)
DATA_pintores:
	defb 06fh,07dh,084h,07dh,09ah,07dh,0b5h,07dh,0d1h,07dh,0ech,07dh,008h,07eh,025h,07eh	; 7d20  o}.}.}.}.}.}.~%~

; ======================================================================
; CODIGO 0x7d30..0x7ede  (430 bytes)
; ======================================================================


pinta_figura:		; Elige una de las ocho rutinas de pintar
	exx			;7d30   ; cambia al otro juego de registros: si cae en media columna
	ld de,(08adah)		;7d31   ; si cae en media columna
	ld bc,(08b32h)		;7d35   ; con que tinta va: 0 o 4
	ld a,(08b30h)		;7d39   ; va del reves
	and 080h		;7d3c   ; va del reves: solo los bits de 0x80
	rlca			;7d3e   ; va del reves: gira a la izquierda
	rlca			;7d3f   ; va del reves: gira a la izquierda
	or c			;7d40   ; va del reves, junto con con que tinta va: 0 o 4, byte bajo
	or e			;7d41   ; va del reves, junto con si cae en media columna, byte bajo
	add a,a			;7d42   ; va del reves + va del reves
	ld d,000h		;7d43   ; D a cero: solo cuenta E
	ld e,a			;7d45   ; va del reves + va del reves, a E
	ld hl,07d20h		;7d46   ; las ocho rutinas de pintar
	add hl,de			;7d49   ; las ocho rutinas de pintar + DE
	ld a,(hl)			;7d4a   ; lee las ocho rutinas de pintar
	inc hl			;7d4b   ; HL al byte siguiente de las ocho rutinas de pintar
	ld h,(hl)			;7d4c   ; H, de las ocho rutinas de pintar
	ld l,a			;7d4d   ; las ocho rutinas de pintar, a L
	push hl			;7d4e   ; HL pasa a IY
	pop iy		;7d4f   ; y ya esta en IY
	ld hl,09f00h		;7d51   ; la tabla de dar la vuelta, copiada
	exx			;7d54   ; vuelve a los de antes
	ex de,hl			;7d55   ; HL pasa a DE: la tabla de dar la vuelta, copiada
pinta_linea:		; Una linea de la figura
	push bc			;7d56   ; guarda BC: hace falta para otra cosa (ancho que se ve)
	push de			;7d57   ; guarda DE: hace falta para otra cosa (ancho que se ve)
	push hl			;7d58   ; guarda HL: hace falta para otra cosa (ancho que se ve)
	ld a,(08b2ch)		;7d59   ; ancho que se ve
	ld b,a			;7d5c   ; ancho que se ve, a B
	jp (iy)		;7d5d
linea_siguiente:		; Una mas abajo
	pop hl			;7d5f   ; HL otra vez, como en 0x7D58
	ld bc,00020h		;7d60   ; 32: una fila del mapa mas abajo
	add hl,bc			;7d63   ; HL + 32: una fila del mapa mas abajo
	pop de			;7d64   ; DE otra vez, como en 0x7D57
	pop bc			;7d65   ; BC otra vez, como en 0x7D56
	ld a,e			;7d66
	add a,c			;7d67
	ld e,a			;7d68
	jr nc,linea_siguiente_1		;7d69   ; no: adelante, a 0x7D6C
	inc d			;7d6b
linea_siguiente_1:
	djnz pinta_linea		;7d6c   ; repite desde 0x7D56, B vueltas: ancho que se ve
	ret			;7d6e   ; fin de linea_siguiente
pinta_derecho:		; Con su mascara
	ld a,(de)			;7d6f   ; lee el byte que toca
	and 0f0h		;7d70   ; A: solo los bits de 0xF0
	cpl			;7d72
	and (hl)			;7d73
	ld c,a			;7d74
	ld a,(de)			;7d75   ; lee el byte que toca
	rlca			;7d76   ; A: gira a la izquierda
	rlca			;7d77   ; A: gira a la izquierda
	rlca			;7d78   ; A: gira a la izquierda
	rlca			;7d79   ; A: gira a la izquierda
	and 0f0h		;7d7a   ; A: solo los bits de 0xF0
	or c			;7d7c
	ld (hl),a			;7d7d   ; lo guarda donde apunta HL
	inc de			;7d7e   ; DE al byte siguiente, que es el que toca
	djnz pinta_derecho_2		;7d7f   ; repite desde 0x7C84, B vueltas
	jp linea_siguiente		;7d81   ; una mas abajo
pinta_derecho_2:		; La otra media
	ld a,(de)			;7d84   ; lee el byte que toca
	rlca			;7d85   ; A: gira a la izquierda
	rlca			;7d86   ; A: gira a la izquierda
	rlca			;7d87   ; A: gira a la izquierda
	rlca			;7d88   ; A: gira a la izquierda
	and 00fh		;7d89   ; A: solo los bits de 0x0F
	cpl			;7d8b
	and (hl)			;7d8c
	ld c,a			;7d8d
	ld a,(de)			;7d8e   ; lee el byte que toca
copia_de_vram:		; Copia de la VRAM a la memoria
	and 00fh		;7d8f   ; A: solo los bits de 0x0F
	or c			;7d91
	ld (hl),a			;7d92   ; lo guarda donde apunta HL
	inc de			;7d93   ; DE al byte siguiente, para la proxima
	inc hl			;7d94   ; HL al byte siguiente, para la proxima
	djnz pinta_derecho		;7d95   ; repite desde 0x7D6F, B vueltas
	jp linea_siguiente		;7d97   ; una mas abajo
pinta_reves:		; Dado la vuelta
	ld a,(de)			;7d9a   ; lee el byte que toca
	exx			;7d9b   ; cambia al otro juego de registros
	ld l,a			;7d9c
	ld a,(hl)			;7d9d   ; lee el byte que toca
	and 0f0h		;7d9e   ; A: solo los bits de 0xF0
	exx			;7da0   ; vuelve a los de antes
	cpl			;7da1
	and (hl)			;7da2
	ld c,a			;7da3
	exx			;7da4   ; cambia al otro juego de registros
	ld a,(hl)			;7da5   ; lee el byte que toca
	and 00fh		;7da6   ; A: solo los bits de 0x0F
	exx			;7da8   ; vuelve a los de antes
	rlca			;7da9   ; A: gira a la izquierda
	rlca			;7daa   ; A: gira a la izquierda
	rlca			;7dab   ; A: gira a la izquierda
	rlca			;7dac   ; A: gira a la izquierda
	or c			;7dad
	ld (hl),a			;7dae   ; lo guarda donde apunta HL
	dec de			;7daf   ; DE, al byte de antes
	djnz pinta_reves_2		;7db0   ; otra media columna, con la otra rutina
	jp linea_siguiente		;7db2   ; una mas abajo
pinta_reves_2:		; Dado la vuelta, la otra media
	ld a,(de)			;7db5   ; lee el byte que toca
	exx			;7db6   ; cambia al otro juego de registros
	ld l,a			;7db7
	ld a,(hl)			;7db8   ; lee el byte que toca
	and 0f0h		;7db9   ; A: solo los bits de 0xF0
	exx			;7dbb   ; vuelve a los de antes
	rlca			;7dbc   ; A: gira a la izquierda
	rlca			;7dbd   ; A: gira a la izquierda
	rlca			;7dbe   ; A: gira a la izquierda
	rlca			;7dbf   ; A: gira a la izquierda
	cpl			;7dc0
	and (hl)			;7dc1
	ld c,a			;7dc2
	exx			;7dc3   ; cambia al otro juego de registros
	ld a,(hl)			;7dc4   ; lee el byte que toca
	and 00fh		;7dc5   ; A: solo los bits de 0x0F
	exx			;7dc7   ; vuelve a los de antes
	or c			;7dc8
	ld (hl),a			;7dc9   ; lo guarda donde apunta HL
	dec de			;7dca   ; DE, al byte de antes
	inc hl			;7dcb   ; HL al byte siguiente, para la proxima
	djnz pinta_reves		;7dcc   ; repite desde 0x7D9A, B vueltas
	jp linea_siguiente		;7dce   ; una mas abajo
pinta_claro_derecho:		; El otro equipo: la tinta, a rayas
	ld a,(de)			;7dd1   ; lee el byte que toca
	and 0f0h		;7dd2   ; A: solo los bits de 0xF0
	cpl			;7dd4
	exx			;7dd5   ; cambia al otro juego de registros
	ld e,a			;7dd6
	exx			;7dd7   ; vuelve a los de antes
	and (hl)			;7dd8
	ld c,a			;7dd9
pinta_e:		; Encima de lo que haya, corrida media celda
	ld a,(de)			;7dda   ; lee el byte que toca
	rlca			;7ddb   ; A: gira a la izquierda
	rlca			;7ddc   ; A: gira a la izquierda
	rlca			;7ddd   ; A: gira a la izquierda
	rlca			;7dde   ; A: gira a la izquierda
	and 0f0h		;7ddf   ; A: solo los bits de 0xF0
	exx			;7de1   ; cambia al otro juego de registros
	and e			;7de2
	exx			;7de3   ; vuelve a los de antes: otra media columna, con la otra rutina
	or c			;7de4
	ld (hl),a			;7de5   ; lo guarda donde apunta HL
	inc de			;7de6   ; DE al byte siguiente, que es el que toca
	djnz pinta_claro_derecho_2		;7de7   ; otra media columna, con la otra rutina
	jp linea_siguiente		;7de9   ; una mas abajo
pinta_claro_derecho_2:		; La otra media
	ld a,(de)			;7dec   ; lee el byte que toca
	rlca			;7ded   ; A: gira a la izquierda
	rlca			;7dee   ; A: gira a la izquierda
	rlca			;7def   ; A: gira a la izquierda
	rlca			;7df0   ; A: gira a la izquierda
	and 00fh		;7df1   ; A: solo los bits de 0x0F
	cpl			;7df3
	exx			;7df4   ; cambia al otro juego de registros
	ld e,a			;7df5
	exx			;7df6   ; vuelve a los de antes
	and (hl)			;7df7
	ld c,a			;7df8
	ld a,(de)			;7df9   ; lee el byte que toca
	and 00fh		;7dfa   ; A: solo los bits de 0x0F
	exx			;7dfc   ; cambia al otro juego de registros
	and e			;7dfd
	exx			;7dfe   ; vuelve a los de antes
	or c			;7dff
	ld (hl),a			;7e00   ; lo guarda donde apunta HL
	inc de			;7e01   ; DE al byte siguiente, para la proxima
	inc hl			;7e02   ; HL al byte siguiente, para la proxima
	djnz pinta_claro_derecho		;7e03   ; repite desde 0x7DD1, B vueltas
	jp linea_siguiente		;7e05   ; una mas abajo
pinta_claro_reves:		; Dado la vuelta
	ld a,(de)			;7e08   ; lee el byte que toca
	exx			;7e09   ; cambia al otro juego de registros
	ld l,a			;7e0a
	ld a,(hl)			;7e0b   ; lee el byte que toca
	and 0f0h		;7e0c   ; A: solo los bits de 0xF0
	cpl			;7e0e
	ld e,a			;7e0f
	exx			;7e10   ; vuelve a los de antes
	and (hl)			;7e11
	ld c,a			;7e12
	exx			;7e13   ; cambia al otro juego de registros
	ld a,(hl)			;7e14   ; lee el byte que toca
	and 00fh		;7e15   ; A: solo los bits de 0x0F
	rlca			;7e17   ; A: gira a la izquierda
	rlca			;7e18   ; A: gira a la izquierda
	rlca			;7e19   ; A: gira a la izquierda
	rlca			;7e1a   ; A: gira a la izquierda
	and e			;7e1b
	exx			;7e1c   ; vuelve a los de antes: otra media columna, con la otra rutina
	or c			;7e1d
	ld (hl),a			;7e1e   ; lo guarda donde apunta HL
	dec de			;7e1f   ; DE, al byte de antes
	djnz pinta_claro_reves_2		;7e20   ; otra media columna, con la otra rutina
	jp linea_siguiente		;7e22   ; una mas abajo
pinta_claro_reves_2:		; Dado la vuelta, la otra media
	ld a,(de)			;7e25   ; lee el byte que toca
	exx			;7e26   ; cambia al otro juego de registros
	ld l,a			;7e27
	ld a,(hl)			;7e28   ; lee el byte que toca
	and 0f0h		;7e29   ; A: solo los bits de 0xF0
	rlca			;7e2b   ; A: gira a la izquierda
	rlca			;7e2c   ; A: gira a la izquierda
	rlca			;7e2d   ; A: gira a la izquierda
	rlca			;7e2e   ; A: gira a la izquierda
	cpl			;7e2f
	ld e,a			;7e30
	exx			;7e31   ; vuelve a los de antes
	and (hl)			;7e32
	ld c,a			;7e33
	exx			;7e34   ; cambia al otro juego de registros
	ld a,(hl)			;7e35   ; lee el byte que toca
	and 00fh		;7e36   ; A: solo los bits de 0x0F
	and e			;7e38
	exx			;7e39   ; vuelve a los de antes
	or c			;7e3a
	ld (hl),a			;7e3b   ; lo guarda donde apunta HL
	dec de			;7e3c   ; DE, al byte de antes
	inc hl			;7e3d   ; HL al byte siguiente, para la proxima
	djnz pinta_claro_reves		;7e3e   ; repite desde 0x7E08, B vueltas
	jp linea_siguiente		;7e40   ; una mas abajo
borra_el_cuadro:		; Los puntos, a cero, y los colores, a rojo oscuro sobre negro
	ld de,(00121h)		;7e43   ; donde se monta la pantalla
	ld hl,01400h		;7e47   ; el final: 0x1400
	add hl,de			;7e4a   ; el final: 0x1400 + donde se monta la pantalla
	ld b,0a0h		;7e4b   ; 160 vueltas
	ld de,00000h		;7e4d   ; con que: 0
	call llena_con_la_pila		;7e50   ; B veces 32 bytes, a golpe de push
	ld hl,08768h		;7e53   ; el final de los colores del cuadro
	ld b,014h		;7e56   ; 20 vueltas
	ld d,0a1h		;7e58
	ld e,d			;7e5a
llena_con_la_pila:		; B veces 32 bytes, a golpe de push
	di			;7e5b   ; sin interrupciones mientras: la pila, guardada en la propia instruccion
	ld (07e78h),sp		;7e5c   ; guarda la pila, guardada en la propia instruccion
	ld sp,hl			;7e60
llena_con_la_pila_1:
	push de			;7e61   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e62   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e63   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e64   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e65   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e66   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e67   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e68   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e69   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e6a   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e6b   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e6c   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e6d   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e6e   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e6f   ; guarda DE: se saca mas adelante, en otra parte
	push de			;7e70   ; guarda DE: se saca mas adelante, en otra parte
	djnz llena_con_la_pila_1		;7e71   ; repite desde 0x7E61, 20 vueltas
	ld (07e7bh),sp		;7e73   ; guarda y la que la recupera
	ld sp,00000h		;7e77   ; el numero se escribe aqui desde 0x7E5C
	ld hl,00000h		;7e7a
	ei			;7e7d   ; vuelven las interrupciones, y con ellas la musica
	ret			;7e7e   ; fin de llena_con_la_pila
pinta_trozo:		; Los puntos y los colores de un trozo de pista
	push af			;7e7f   ; guarda A y banderas mientras llama a copia_trozo
	push bc			;7e80   ; guarda BC mientras llama a copia_trozo
	call copia_trozo		;7e81   ; linea a linea, saltando dentro de una tira de LDI
	pop bc			;7e84   ; BC otra vez: si cada celda lleva su color
	srl b		;7e85   ; B: entre 2
	srl b		;7e87   ; B: entre 2
	srl b		;7e89   ; B: entre 2
	ld a,(08adfh)		;7e8b   ; si cada celda lleva su color
	or a			;7e8e   ; si cada celda lleva su color: es cero?
	jr nz,pinta_trozo_1		;7e8f   ; no: adelante, a 0x7E98: donde van los colores en el cuadro
	pop af			;7e91   ; A y banderas otra vez: donde van los colores en el cuadro
	ld hl,(08ad8h)		;7e92   ; donde van los colores en el cuadro
	jp color_igual		;7e95   ; todo de un color
pinta_trozo_1:
	pop af			;7e98   ; saca A y banderas, que se guardo antes de llegar aqui
	ld de,(08ad8h)		;7e99   ; donde van los colores en el cuadro
	ld hl,(08ad6h)		;7e9d   ; los colores del trozo de pista
	jr copia_trozo_1		;7ea0   ; adelante, a 0x7EAF
copia_trozo:		; Linea a linea, saltando dentro de una tira de LDI
	exx			;7ea2   ; cambia al otro juego de registros: 0 vueltas
	ld c,a			;7ea3
	ld b,000h		;7ea4   ; 0 vueltas
	ld hl,07f25h		;7ea6   ; el final de la tira de LDI
	sbc hl,bc		;7ea9   ; el final de la tira de LDI - BC
	ld (07eb5h),hl		;7eab   ; guarda a donde se entra en la tira de LDI
	exx			;7eae   ; vuelve a los de antes
copia_trozo_1:
	srl c		;7eaf   ; C: entre 2
copia_trozo_2:
	push bc			;7eb1   ; guarda BC mientras llama a la BIOS
	push hl			;7eb2   ; guarda HL mientras llama a la BIOS
	push de			;7eb3   ; guarda DE, que saldra en HL
	call 00000h		;7eb4   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	pop hl			;7eb7   ; HL, con lo que habia en DE
	ld de,00020h		;7eb8   ; 32: una fila del mapa mas abajo
	add hl,de			;7ebb   ; HL + 32: una fila del mapa mas abajo
	ex de,hl			;7ebc   ; HL pasa a DE, y al reves
	pop hl			;7ebd   ; HL otra vez, como en 0x7EB2
	pop bc			;7ebe   ; BC otra vez, como en 0x7EB1
	ld a,l			;7ebf
	add a,c			;7ec0
	ld l,a			;7ec1
	jr nc,copia_trozo_3		;7ec2   ; no: adelante, a 0x7EC5
	inc h			;7ec4
copia_trozo_3:
	djnz copia_trozo_2		;7ec5   ; repite desde 0x7EB1, 256 vueltas
	ret			;7ec7   ; fin de copia_trozo
color_igual:		; Todo de un color
	ld c,b			;7ec8
	srl a		;7ec9   ; A: entre 2
	ld b,a			;7ecb
color_igual_1:
	push bc			;7ecc   ; guarda BC: el bucle lo gasta
	push hl			;7ecd   ; guarda HL: el bucle lo gasta
	ld a,(08addh)		;7ece   ; el color, o donde estan
color_igual_2:
	ld (hl),a			;7ed1   ; lo guarda donde apunta HL
	inc hl			;7ed2   ; HL al byte siguiente, para la proxima
	djnz color_igual_2		;7ed3   ; repite desde 0x7ED1, B vueltas
	pop hl			;7ed5   ; HL otra vez, como en 0x7ECD
	ld c,020h		;7ed6
	add hl,bc			;7ed8   ; HL + BC
	pop bc			;7ed9   ; BC otra vez, como en 0x7ECC
	dec c			;7eda
	jr nz,color_igual_1		;7edb   ; no: atras, a 0x7ECC: el color, o donde estan
	ret			;7edd   ; fin de color_igual

; ----------------------------------------------------------------------
; DATOS suelto_ldi: Llamar a la tira de LDI; nadie lo llama
;   0x7ede..0x7ee5  (7 bytes)
DATA_suelto_ldi:
	defb 0d5h,0cdh,0e5h,07eh,0d1h,014h,0c9h	; 7ede

; ----------------------------------------------------------------------
; DATOS tira_de_ldi: Treinta y dos LDI y un ret: se entra segun cuantos hacen
;   falta
;   0x7ee5..0x7f26  (65 bytes)
DATA_tira_de_ldi:
	defb 0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h	; 7ee5  ................
	defb 0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h	; 7ef5  ................
	defb 0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h	; 7f05  ................
	defb 0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h,0edh,0a0h	; 7f15  ................
	defb 0c9h	; 7f25

; ----------------------------------------------------------------------
; DATOS tipos: Los dieciseis tipos, ocho bytes: la rutina de siempre, la tabla
;   de rutinas por estado y la de posturas
;   0x7f26..0x7fa6  (128 bytes)
DATA_tipos:
	defb 0ffh,0ffh,03dh,023h,0a6h,07fh,0eah,07fh,0ffh,0ffh,03dh,023h,0a6h,07fh,0eah,07fh	; 7f26  ..=#......=#....
	defb 0ffh,0ffh,03dh,023h,0a6h,07fh,0eah,07fh,0ffh,0ffh,03dh,023h,0a6h,07fh,0eah,07fh	; 7f36  ..=#......=#....
	defb 0ffh,0ffh,03dh,023h,0a6h,07fh,0eah,07fh,0ffh,0ffh,038h,02ch,0b0h,07fh,0eah,07fh	; 7f46  ..=#......8,....
	defb 0ffh,0ffh,038h,02ch,0b0h,07fh,0eah,07fh,0ffh,0ffh,038h,02ch,0b0h,07fh,0eah,07fh	; 7f56  ..8,......8,....
	defb 0ffh,0ffh,038h,02ch,0b0h,07fh,0eah,07fh,0ffh,0ffh,038h,02ch,0b0h,07fh,0eah,07fh	; 7f66  ..8,......8,....
	defb 0ffh,0ffh,0b5h,005h,0bah,07fh,0cah,081h,0ffh,0ffh,0dch,021h,0d2h,07fh,0cch,081h	; 7f76  ...........!....
	defb 0ffh,0ffh,00bh,022h,0d8h,07fh,0d4h,081h,0ffh,0ffh,03fh,035h,0deh,07fh,0dch,081h	; 7f86  ..."......?5....
	defb 0ffh,0ffh,013h,037h,0e6h,07fh,0deh,081h,0ffh,0ffh,013h,037h,0e8h,07fh,0deh,081h	; 7f96  ...7.......7....

; ----------------------------------------------------------------------
; DATOS estados: Las rutinas de cada estado, tipo por tipo
;   0x7fa6..0x7fea  (68 bytes)
DATA_estados:
	defb 076h,023h,0a1h,023h,019h,026h,054h,02ah,09eh,02ah,071h,02ch,09ch,02ch,018h,02fh	; 7fa6  v#.#.&T*.*q,.,./
	defb 053h,033h,0a1h,033h,0a7h,006h,0c5h,006h,0f9h,006h,000h,007h,0cfh,007h,0d6h,007h	; 7fb6  S3.3............
	defb 050h,008h,0cah,008h,058h,009h,0eeh,009h,090h,00ah,033h,00bh,0ddh,021h,0f1h,021h	; 7fc6  P...X.....3..!.!
	defb 00ah,022h,00ch,022h,020h,022h,039h,022h,044h,035h,08ch,035h,05dh,036h,0cch,036h	; 7fd6  ."." "9"D5.5]6.6
	defb 018h,037h,01eh,037h	; 7fe6

; ----------------------------------------------------------------------
; DATOS posturas_de_jugador: 48 posturas por cinco direcciones; el bit 15 les
;   da la vuelta
;   0x7fea..0x81ca  (480 bytes)
DATA_posturas_de_jugador:
	defb 081h,037h,08eh,037h,09bh,037h,08eh,037h,081h,0b7h,08eh,0b7h,09bh,0b7h,08eh,0b7h	; 7fea  .7.7.7.7........
	defb 0a8h,037h,0bah,037h,0cch,037h,0bah,037h,0a8h,0b7h,0bah,0b7h,0cch,0b7h,0bah,0b7h	; 7ffa  .7.7.7.7........
	defb 0ebh,037h,0ebh,0b7h,0deh,037h,0deh,0b7h,0f8h,037h,0f8h,0b7h,005h,038h,005h,0b8h	; 800a  .7...7...7...8..
	defb 012h,038h,012h,0b8h,01fh,038h,01fh,0b8h,02ch,038h,02ch,0b8h,039h,038h,039h,0b8h	; 801a  .8...8..,8,.989.
	defb 046h,038h,046h,0b8h,053h,038h,053h,0b8h,060h,038h,0bah,037h,072h,038h,0bah,037h	; 802a  F8F.S8S.`8.7r8.7
	defb 060h,0b8h,0bah,0b7h,072h,0b8h,0bah,0b7h,084h,038h,084h,0b8h,091h,038h,091h,0b8h	; 803a  `...r....8...8..
	defb 09eh,038h,0abh,038h,0b8h,038h,0abh,038h,09eh,0b8h,0abh,0b8h,0b8h,0b8h,0abh,0b8h	; 804a  .8.8.8.8........
	defb 0c5h,038h,0d7h,038h,0e9h,038h,0d7h,038h,0c5h,0b8h,0d7h,0b8h,0e9h,0b8h,0d7h,0b8h	; 805a  .8.8.8.8........
	defb 0ebh,037h,0ebh,0b7h,0deh,037h,0deh,0b7h,0f8h,037h,0f8h,0b7h,005h,038h,005h,0b8h	; 806a  .7...7...7...8..
	defb 012h,038h,012h,0b8h,01fh,038h,01fh,0b8h,02ch,038h,02ch,0b8h,0fbh,038h,0fbh,0b8h	; 807a  .8...8..,8,..8..
	defb 008h,039h,008h,0b9h,053h,038h,053h,0b8h,015h,039h,0d7h,038h,027h,039h,0d7h,038h	; 808a  .9..S8S..9.8'9.8
	defb 015h,0b9h,0d7h,0b8h,027h,0b9h,0d7h,0b8h,084h,038h,084h,0b8h,091h,038h,091h,0b8h	; 809a  ....'....8...8..
	defb 031h,03ah,03eh,03ah,04bh,03ah,03eh,03ah,031h,0bah,03eh,0bah,04bh,0bah,03eh,0bah	; 80aa  1:>:K:>:1.>.K.>.
	defb 058h,03ah,06ah,03ah,07ch,03ah,06ah,03ah,058h,0bah,06ah,0bah,07ch,0bah,06ah,0bah	; 80ba  X:j:|:j:X.j.|.j.
	defb 0ebh,037h,0ebh,0b7h,0deh,037h,0deh,0b7h,0f8h,037h,0f8h,0b7h,005h,038h,005h,0b8h	; 80ca  .7...7...7...8..
	defb 012h,038h,012h,0b8h,01fh,038h,01fh,0b8h,02ch,038h,02ch,0b8h,08eh,03ah,08eh,0bah	; 80da  .8...8..,8,..:..
	defb 09bh,03ah,09bh,0bah,053h,038h,053h,0b8h,0a8h,03ah,06ah,03ah,0bah,03ah,06ah,03ah	; 80ea  .:..S8S..:j:.:j:
	defb 0a8h,0bah,06ah,0bah,0bah,0bah,06ah,0bah,084h,038h,084h,0b8h,091h,038h,091h,0b8h	; 80fa  ..j...j..8...8..
	defb 0cch,03ah,0d9h,03ah,0e6h,03ah,0d9h,03ah,0cch,03ah,0d9h,03ah,0e6h,03ah,0d9h,03ah	; 810a  .:.:.:.:.:.:.:.:
	defb 0f3h,03ah,000h,03bh,012h,03bh,000h,03bh,0f3h,03ah,000h,03bh,012h,03bh,000h,03bh	; 811a  .:.;.;.;.:.;.;.;
	defb 031h,03bh,031h,0bbh,024h,03bh,024h,0bbh,0f8h,037h,0f8h,0b7h,005h,038h,005h,0b8h	; 812a  1;1.$;$..7...8..
	defb 012h,038h,012h,0b8h,01fh,038h,01fh,0b8h,02ch,038h,02ch,0b8h,03eh,03bh,03eh,0bbh	; 813a  .8...8..,8,.>;>.
	defb 04bh,03bh,04bh,0bbh,053h,038h,053h,0b8h,058h,03bh,000h,03bh,06ah,03bh,000h,03bh	; 814a  K;K.S8S.X;.;j;.;
	defb 058h,03bh,000h,03bh,06ah,03bh,000h,03bh,084h,038h,084h,0b8h,091h,038h,091h,0b8h	; 815a  X;.;j;.;.8...8..
	defb 07ch,03bh,089h,03bh,096h,03bh,089h,03bh,07ch,03bh,089h,03bh,096h,03bh,089h,03bh	; 816a  |;.;.;.;|;.;.;.;
	defb 0a3h,03bh,0b0h,03bh,0c2h,03bh,0b0h,03bh,0a3h,03bh,0b0h,03bh,0c2h,03bh,0b0h,03bh	; 817a  .;.;.;.;.;.;.;.;
	defb 0e1h,03bh,0e1h,0bbh,0d4h,03bh,0d4h,0bbh,0f8h,037h,0f8h,0b7h,005h,038h,005h,0b8h	; 818a  .;...;...7...8..
	defb 012h,038h,012h,0b8h,01fh,038h,01fh,0b8h,02ch,038h,02ch,0b8h,0eeh,03bh,0eeh,0bbh	; 819a  .8...8..,8,..;..
	defb 0fbh,03bh,0fbh,0bbh,053h,038h,053h,0b8h,008h,03ch,0b0h,03bh,01ah,03ch,0b0h,03bh	; 81aa  .;..S8S..<.;.<.;
	defb 008h,03ch,0b0h,03bh,01ah,03ch,0b0h,03bh,084h,038h,084h,0b8h,091h,038h,091h,0b8h	; 81ba  .<.;.<.;.8...8..

; ----------------------------------------------------------------------
; DATOS otras_posturas: El balon, las dos redes, y la marca
;   0x81ca..0x81e0  (22 bytes)
DATA_otras_posturas:
	defb 04ch,037h,059h,037h,061h,037h,069h,037h,071h,037h,059h,0b7h,061h,0b7h,069h,0b7h	; 81ca  L7Y7a7i7q7Y.a.i.
	defb 071h,0b7h,031h,03ah,079h,037h	; 81da

; ----------------------------------------------------------------------
; DATOS colores_por_tipo: Un color por tipo, que aqui es siempre el mismo
;   0x81e0..0x81f0  (16 bytes)
DATA_colores_por_tipo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81e0  ................

; ======================================================================
; CODIGO 0x81f0..0x8215  (37 bytes)
; ======================================================================


la_interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	di			;81f0   ; sin interrupciones: va a usar la pila o el VDP
	push ix		;81f1   ; guarda IX mientras llama a llama_bios
	push iy		;81f3   ; guarda IY mientras llama a llama_bios
	push hl			;81f5   ; guarda HL mientras llama a llama_bios
	push bc			;81f6   ; guarda BC mientras llama a llama_bios
	push de			;81f7   ; guarda DE mientras llama a llama_bios
	push af			;81f8   ; guarda A y banderas mientras llama a llama_bios
	exx			;81f9   ; cambia al otro juego de registros
	push hl			;81fa   ; guarda HL mientras llama a llama_bios
	push bc			;81fb   ; guarda BC mientras llama a llama_bios
	push de			;81fc   ; guarda DE mientras llama a llama_bios
	ex af,af'			;81fd   ; guarda A en el otro juego: la interrupcion del Z80
	push af			;81fe   ; guarda A y banderas mientras llama a llama_bios
	ld ix,00038h		;81ff   ; la interrupcion del Z80
	call llama_bios		;8203   ; la rutina IX de la BIOS
	pop af			;8206   ; A y banderas otra vez, como en 0x81FE
	ex af,af'			;8207   ; recupera el A guardado
	pop de			;8208   ; DE otra vez, como en 0x81FC
	pop bc			;8209   ; BC otra vez, como en 0x81FB
	pop hl			;820a   ; HL otra vez, como en 0x81FA
	exx			;820b   ; vuelve a los de antes
	pop af			;820c   ; A y banderas otra vez, como en 0x81F8
	pop de			;820d   ; DE otra vez, como en 0x81F7
	pop bc			;820e   ; BC otra vez, como en 0x81F6
	pop hl			;820f   ; HL otra vez, como en 0x81F5
	pop iy		;8210   ; IY otra vez, como en 0x81F3
	pop ix		;8212   ; IX otra vez, como en 0x81F1
	ret			;8214   ; fin de la_interrupcion

; ----------------------------------------------------------------------
; DATOS suelto_quita_gancho: Dejar la interrupcion como estaba; nadie lo llama
;   0x8215..0x8222  (13 bytes)
DATA_suelto_quita_gancho:
	defb 0f3h,021h,0cfh,08ah,011h,09fh,0fdh,001h,005h,000h,0edh,0b0h,0c9h	; 8215  .!...........

; ======================================================================
; CODIGO 0x8222..0x829e  (124 bytes)
; ======================================================================


gancho:		; Un ret, que 0x8549 quita al empezar
	ret			;8222   ; se quita en 0x8549, y entonces sigue en cada_cuadro
cada_cuadro:		; Una cuenta, la musica, y la cuenta atras
	ld a,(08b05h)		;8223   ; cuadros que van pasando
	inc a			;8226   ; cuadros que van pasando + 1
	ld (08b05h),a		;8227   ; guarda cuadros que van pasando
	call toca		;822a   ; un cuadro de musica
	jp cuenta_los_cuadros		;822d   ; una cuenta atras que nadie pone
lee_los_mandos:		; Los de los dos jugadores
	ld e,000h		;8230
	ld hl,00f5eh		;8232   ; las teclas del 1
	call lee_teclas		;8235   ; A, las teclas de la lista HL
	ld (08c34h),a		;8238   ; guarda el mando del 1
	ld a,(08c38h)		;823b   ; si el 1 juega con teclas
	or a			;823e   ; si el 1 juega con teclas: es cero?
	call z,palanca_del_1		;823f   ; en lugar de sus teclas
	ld a,(08c3ah)		;8242   ; si juegan dos
	or a			;8245   ; si juegan dos: es cero?
	ret z			;8246   ; sale de lee_los_mandos si es cero: si juegan dos
	ld a,(08c39h)		;8247   ; si el 2 juega con teclas
	or a			;824a   ; si el 2 juega con teclas: es cero?
	jp z,palanca_del_2		;824b   ; si: en lugar de sus teclas
	ld e,000h		;824e
	ld hl,00f6dh		;8250   ; las teclas del 2
	call mira_las_teclas		;8253   ; lo mismo, con el teclado ya leido
	ld (08c35h),a		;8256   ; guarda el mando del 2
	ret			;8259   ; fin de lee_los_mandos
lee_teclas:		; A, las teclas de la lista HL
	push de			;825a   ; guarda DE mientras llama a lee_el_teclado
	push hl			;825b   ; guarda HL mientras llama a lee_el_teclado
	call lee_el_teclado		;825c   ; las nueve filas, a la memoria
	pop hl			;825f   ; HL otra vez, como en 0x825B
	pop de			;8260   ; DE otra vez, como en 0x825A
mira_las_teclas:		; Lo mismo, con el teclado ya leido
	ld c,000h		;8261
	ld b,(hl)			;8263
mira_las_teclas_1:
	inc hl			;8264   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8265   ; lee el byte que toca
	inc hl			;8266   ; HL al byte siguiente, para la proxima
	push de			;8267   ; guarda DE mientras llama a esta_pulsada
	push hl			;8268   ; guarda HL mientras llama a esta_pulsada
	push bc			;8269   ; guarda BC mientras llama a esta_pulsada
	call esta_pulsada		;826a   ; NZ si lo esta la tecla A
	pop bc			;826d   ; BC otra vez, como en 0x8269
	pop hl			;826e   ; HL otra vez, como en 0x8268
	pop de			;826f   ; DE otra vez, como en 0x8267
	jr z,mira_las_teclas_3		;8270   ; si: adelante, a 0x8279
	ld a,(hl)			;8272   ; lee el byte que toca
	bit 7,e		;8273   ; bit 7 de E?
	jr nz,mira_las_teclas_2		;8275   ; si: adelante, a 0x8278
	or c			;8277
mira_las_teclas_2:
	ld c,a			;8278
mira_las_teclas_3:
	djnz mira_las_teclas_1		;8279   ; repite desde 0x8264, B vueltas
	ld a,c			;827b
	ret			;827c   ; fin de mira_las_teclas
palanca_del_1:		; En lugar de sus teclas
	ld a,(08c34h)		;827d   ; el mando del 1
	and 0e0h		;8280   ; el mando del 1: solo los bits de 0xE0
	ld b,a			;8282   ; el mando del 1, a B
	ld c,000h		;8283
	ld a,001h		;8285   ; que palanca: 1
	push bc			;8287   ; guarda BC mientras llama a lee_palanca
	call lee_palanca		;8288   ; la direccion y el boton de la palanca A
	pop bc			;828b   ; BC otra vez: el mando del 1
	and 01fh		;828c   ; A: solo los bits de 0x1F
	or b			;828e
	ld (08c34h),a		;828f   ; guarda el mando del 1
	ret			;8292   ; fin de palanca_del_1
palanca_del_2:		; En lugar de sus teclas
	ld a,002h		;8293   ; que palanca: 2
	ld c,000h		;8295
	call lee_palanca		;8297   ; la direccion y el boton de la palanca A
	ld (08c35h),a		;829a   ; guarda el mando del 2
	ret			;829d   ; fin de palanca_del_2

; ----------------------------------------------------------------------
; DATOS suelto_palanca: Leer la palanca 1; nadie lo llama
;   0x829e..0x82a2  (4 bytes)
DATA_suelto_palanca:
	defb 03eh,001h,00eh,000h	; 829e

; ======================================================================
; CODIGO 0x82a2..0x82cb  (41 bytes)
; ======================================================================


lee_palanca:		; La direccion y el boton de la palanca A
	push af			;82a2   ; guarda A y banderas mientras llama a llama_bios y suma_direccion
	ld ix,000d5h		;82a3   ; GTSTCK: la palanca
	call llama_bios		;82a7   ; la rutina IX de la BIOS
	or a			;82aa   ; sin acarreo
	call nz,suma_direccion		;82ab   ; los bits de una direccion de la palanca
	pop af			;82ae   ; A y banderas otra vez: la rutina IX de la BIOS
	push bc			;82af   ; guarda BC mientras llama a llama_bios
	ld ix,000d8h		;82b0   ; GTTRIG: el disparo
	call llama_bios		;82b4   ; la rutina IX de la BIOS
	pop bc			;82b7   ; BC otra vez, como en 0x82AF
	or a			;82b8   ; A es cero?
	jr z,lee_palanca_1		;82b9   ; si: adelante, a 0x82BD
	set 4,c		;82bb   ; pone el bit 4 de C
lee_palanca_1:
	ld a,c			;82bd
	ret			;82be   ; fin de lee_palanca
suma_direccion:		; Los bits de una direccion de la palanca
	ld hl,l82cah		;82bf
	add a,l			;82c2
	ld l,a			;82c3
	jr nc,suma_direccion_1		;82c4   ; no: adelante, a 0x82C7
	inc h			;82c6
suma_direccion_1:
	ld a,(hl)			;82c7   ; lee el byte que toca
	or c			;82c8
	ld c,a			;82c9
L_82CA:
	ret			;82ca   ; fin de suma_direccion

; ----------------------------------------------------------------------
; DATOS palancas: Que mando vale cada direccion de la palanca
;   0x82cb..0x82d3  (8 bytes)
DATA_palancas:
	defb 001h,009h,008h,00ah,002h,006h,004h,005h	; 82cb  ........

; ======================================================================
; CODIGO 0x82d3..0x831b  (72 bytes)
; ======================================================================


esta_pulsada:		; NZ si lo esta la tecla A
	ld hl,08324h		;82d3   ; el teclado, fila a fila
	call bit_de_la_tecla		;82d6   ; HL, su fila
	and (hl)			;82d9
	ret			;82da   ; fin de esta_pulsada
bit_de_la_tecla:		; HL, su fila; A, su bit
	push de			;82db   ; guarda DE: hace falta para otra cosa
	push af			;82dc   ; guarda A y banderas: hace falta para otra cosa
	and 0f8h		;82dd   ; A: solo los bits de 0xF8
	rrca			;82df   ; A: gira a la derecha
	rrca			;82e0   ; A: gira a la derecha
	rrca			;82e1   ; A: gira a la derecha
	ld e,a			;82e2
	ld d,000h		;82e3   ; D a cero: solo cuenta E
	add hl,de			;82e5   ; HL + DE
	pop af			;82e6   ; A y banderas otra vez: un bit por tecla
	push hl			;82e7   ; guarda HL: hace falta para otra cosa (un bit por tecla)
	ld hl,0832eh		;82e8   ; un bit por tecla
	and 007h		;82eb   ; A: solo los bits de 7
	ld e,a			;82ed
	add hl,de			;82ee   ; un bit por tecla + DE
	ld a,(hl)			;82ef   ; lee un bit por tecla
	pop hl			;82f0   ; HL otra vez, como en 0x82E7
	pop de			;82f1   ; DE otra vez, como en 0x82DB
	ret			;82f2   ; fin de bit_de_la_tecla
lee_el_teclado:		; Las nueve filas, a la memoria
	push ix		;82f3   ; guarda IX mientras llama a llama_bios
	ld hl,0831bh		;82f5   ; las filas del teclado
	ld ix,08324h		;82f8   ; el teclado, fila a fila
	ld b,009h		;82fc   ; 9 vueltas
lee_el_teclado_1:
	push bc			;82fe   ; guarda BC mientras llama a llama_bios
	push hl			;82ff   ; guarda HL mientras llama a llama_bios
	push ix		;8300   ; guarda IX mientras llama a llama_bios
	ld a,(hl)			;8302   ; lee las filas del teclado
	ld ix,00141h		;8303   ; SNSMAT: una fila del teclado
	call llama_bios		;8307   ; la rutina IX de la BIOS
	xor 0ffh		;830a   ; A, con los bits de 0xFF del reves
	pop ix		;830c   ; IX otra vez: esa fila del teclado
	pop hl			;830e   ; HL otra vez: esa fila del teclado
	ld (ix+000h),a		;830f   ; guarda esa fila del teclado
	inc ix		;8312   ; IX al byte siguiente
	inc hl			;8314   ; HL al byte siguiente, para la proxima
	pop bc			;8315   ; BC otra vez, como en 0x82FE
	djnz lee_el_teclado_1		;8316   ; repite desde 0x82FE, 9 vueltas
	pop ix		;8318   ; IX otra vez, como en 0x82F3
	ret			;831a   ; fin de lee_el_teclado

; ----------------------------------------------------------------------
; DATOS filas_del_teclado: Las nueve que se leen
;   0x831b..0x8324  (9 bytes)
DATA_filas_del_teclado:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h	; 831b  .........

; ----------------------------------------------------------------------
; DATOS teclado: Como estaban
;   0x8324..0x832e  (10 bytes)
DATA_teclado:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8324  ..........

; ----------------------------------------------------------------------
; DATOS bits: Un bit por tecla
;   0x832e..0x8336  (8 bytes)
DATA_bits:
	defb 001h,002h,004h,008h,010h,020h,040h,080h	; 832e  ..... @.

; ======================================================================
; CODIGO 0x8336..0x833e  (8 bytes)
; ======================================================================


al_registro:		; C al registro A del PSG
	out (0a0h),a		;8336   ; elige el registro del PSG
	push af			;8338   ; guarda A y banderas: hace falta para otra cosa (su valor)
	ld a,c			;8339
	out (0a1h),a		;833a   ; su valor
	pop af			;833c   ; A y banderas otra vez, como en 0x8338
	ret			;833d   ; fin de al_registro

; ----------------------------------------------------------------------
; DATOS suelto_silencio: Los registros del PSG, a cero; nadie lo llama
;   0x833e..0x834f  (17 bytes)
DATA_suelto_silencio:
	defb 006h,00eh,00eh,000h,078h,03dh,0cdh,036h,083h,010h,0f9h,00eh,03fh,03eh,007h,018h	; 833e  ....x=.6....?>..
	defb 0e7h	; 834e

; ======================================================================
; CODIGO 0x834f..0x8374  (37 bytes)
; ======================================================================


llama_bios:		; La rutina IX de la BIOS
	ex af,af'			;834f   ; guarda A en el otro juego
	push af			;8350   ; guarda A y banderas mientras llama a la BIOS
	ex af,af'			;8351   ; recupera el A guardado: EXPTBL: la ranura de la BIOS
	push iy		;8352   ; guarda IY mientras llama a la BIOS
	ld iy,(0fcc0h)		;8354   ; EXPTBL: la ranura de la BIOS
	call 0001ch		;8358   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	pop iy		;835b   ; IY otra vez, como en 0x8352
	ex af,af'			;835d   ; guarda A en el otro juego
	pop af			;835e   ; A y banderas otra vez, como en 0x8350
	ex af,af'			;835f   ; recupera el A guardado
	ret			;8360   ; fin de llama_bios
a_vram:		; A en la direccion HL de la VRAM
	di			;8361   ; sin interrupciones mientras: al VDP
	push af			;8362   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;8363
	out (099h),a		;8364   ; al VDP
	ld a,h			;8366
	and 03fh		;8367   ; solo 14 bits de direccion
	or 040h		;8369   ; bit 6: es para escribir
	out (099h),a		;836b   ; al VDP
	ex (sp),hl			;836d   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;836e   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;836f   ; A y banderas otra vez: a la VRAM
	out (098h),a		;8370   ; a la VRAM
	ei			;8372   ; vuelven las interrupciones, y con ellas la musica
	ret			;8373   ; fin de a_vram

; ----------------------------------------------------------------------
; DATOS suelto_ranuras: Copiar a la VRAM, y una copia de las rutinas de la
;   BIOS para otras ranuras; nadie lo llama
;   0x8374..0x84e9  (373 bytes)
DATA_suelto_ranuras:
	defb 0f3h,07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,07eh,0d3h,098h	; 8374  .{..z.?.@....~..
	defb 023h,00bh,079h,0b0h,020h,0f7h,0fbh,0c9h,0cdh,0ach,083h,0cdh,097h,083h,0cdh,099h	; 8384  #.y. ...........
	defb 083h,0fbh,0c9h,0ddh,0e9h,0f3h,0e5h,0d5h,0c5h,0f5h,021h,000h,000h,03ah,0d5h,08ah	; 8394  ..........!..:..
	defb 0cdh,0bfh,083h,0f1h,0c1h,0d1h,0e1h,0c9h,0f3h,0e5h,0c5h,0d5h,0f5h,021h,000h,000h	; 83a4  .............!..
	defb 03ah,0c1h,0fch,0cdh,0bfh,083h,0f1h,0d1h,0c1h,0e1h,0c9h,0cdh,0f6h,083h,0fah,0cch	; 83b4  :...............
	defb 083h,0dbh,0a8h,0a1h,0b0h,0d3h,0a8h,0c9h,0e5h,0cdh,05fh,084h,04fh,006h,000h,07dh	; 83c4  .........._.O..}
	defb 0a4h,0b2h,021h,0c5h,0fch,009h,077h,0e1h,079h,018h,0e0h,0d9h,008h,0fdh,0e5h,0f1h	; 83d4  ..!...w.y.......
	defb 0ddh,0e5h,0e1h,0cdh,0f6h,083h,0fah,01bh,084h,0dbh,0a8h,0f5h,0a1h,0b0h,0d9h,0c3h	; 83e4  ................
	defb 08ch,0f3h,0f3h,0f5h,07ch,007h,007h,0e6h,003h,05fh,03eh,0c0h,007h,007h,01dh,0f2h	; 83f4  ....|...._>.....
	defb 000h,084h,05fh,02fh,04fh,0f1h,0f5h,0e6h,003h,03ch,047h,03eh,0abh,0c6h,055h,010h	; 8404  .._/O....<G>..U.
	defb 0fch,057h,0a3h,047h,0f1h,0a7h,0c9h,0f5h,0e6h,003h,020h,006h,07ch,0e6h,0c0h,0cah	; 8414  .W.G...... .|...
	defb 093h,084h,0f1h,0cdh,05fh,084h,0f5h,0fdh,0e1h,0e5h,0c5h,04fh,006h,000h,07dh,0a4h	; 8424  ...._......O..}.
	defb 0b2h,021h,0c5h,0fch,009h,077h,0e5h,008h,0d9h,0cdh,0dfh,083h,0d9h,008h,0e1h,0c1h	; 8434  .!...w..........
	defb 0d1h,0edh,057h,0f5h,078h,0e6h,03fh,0b1h,0f3h,0d3h,0a8h,07bh,032h,0ffh,0ffh,078h	; 8444  ..W.x.?....{2..x
	defb 0d3h,0a8h,073h,0f1h,0e2h,05ch,084h,0fbh,008h,0d9h,0c9h,0f5h,07ah,0e6h,0c0h,04fh	; 8454  ..s..\......z..O
	defb 0f1h,0f5h,057h,0dbh,0a8h,047h,0e6h,03fh,0b1h,0d3h,0a8h,07ah,00fh,00fh,0e6h,003h	; 8464  ..W..G.?...z....
	defb 057h,03eh,0abh,0c6h,055h,015h,0f2h,077h,084h,0a3h,057h,07bh,02fh,067h,03ah,0ffh	; 8474  W>..U..w..W{/g:.
	defb 0ffh,02fh,06fh,0a4h,0b2h,032h,0ffh,0ffh,078h,0d3h,0a8h,0f1h,0e6h,003h,0c9h,0f1h	; 8484  ./o..2..x.......
	defb 016h,0fch,0e6h,00ch,00fh,00fh,067h,0dbh,0a8h,047h,0e6h,03fh,0d3h,0a8h,03ah,0ffh	; 8494  ......g..G.?..:.
	defb 0ffh,02fh,04fh,0a2h,0b4h,05fh,032h,0ffh,0ffh,078h,0a2h,0d3h,0a8h,078h,032h,0c5h	; 84a4  ./O.._2..x...x2.
	defb 0ffh,0c5h,0d9h,008h,0cdh,098h,0f3h,0f3h,008h,0d9h,0c1h,078h,0e6h,03fh,0d3h,0a8h	; 84b4  ...........x.?..
	defb 079h,032h,0ffh,0ffh,078h,0d3h,0a8h,079h,032h,0c5h,0fch,008h,0d9h,0c9h,005h,018h	; 84c4  y2..x..y2.......
	defb 010h,01bh,008h,01ch,004h,01ah,002h,019h,001h,005h,024h,010h,021h,008h,020h,004h	; 84d4  ..........$.!. .
	defb 022h,002h,023h,001h,0c9h	; 84e4

; ======================================================================
; CODIGO 0x84e9..0x8574  (139 bytes)
; ======================================================================


color_del_borde:		; CHGCLR
	ld a,000h		;84e9   ; 0, para BDRCLR: el color del borde
	ld (0f3ebh),a		;84eb   ; guarda BDRCLR: el color del borde
	ld ix,00062h		;84ee   ; CHGCLR: cambia los colores
	call llama_bios		;84f2   ; la rutina IX de la BIOS
	ret			;84f5   ; fin de color_del_borde
pon_gancho:		; Los dos ganchos de la interrupcion
	di			;84f6   ; sin interrupciones mientras: H.TIMI: el gancho de la interrupcion
	ld hl,0fd9fh		;84f7   ; H.TIMI: el gancho de la interrupcion
	ld de,08acfh		;84fa   ; la rutina: sigue en cuenta_los_cuadros
	ld bc,00005h		;84fd   ; 5 bytes
	ldir		;8500   ; copia H.TIMI: el gancho de la interrupcion en: la rutina
	ld a,0c3h		;8502   ; 0xC3, para H.TIMI: el gancho de la interrupcion
	ld hl,08222h		;8504   ; el ret del gancho
	ld (0fd9fh),a		;8507   ; guarda H.TIMI: el gancho de la interrupcion
	ld (0fda0h),hl		;850a   ; guarda H.TIMI, la direccion
	ld hl,081f0h		;850d   ; la rutina: guarda todo y llama a la rutina 0x0038 de la BIOS
	ld (00038h),a		;8510   ; guarda la interrupcion del Z80
	ld (00039h),hl		;8513   ; guarda la interrupcion, la direccion
	ei			;8516   ; vuelven las interrupciones, y con ellas la musica
	ret			;8517   ; fin de pon_gancho
pon_screen_2:		; SCREEN 2, con los puntos y los colores borrados
	ld a,(0f3e0h)		;8518   ; RG1SAV: el registro 1 del VDP
	or 000h		;851b   ; RG1SAV: el registro 1 del VDP, con los bits de 0 puestos
	ld (0f3e0h),a		;851d   ; guarda RG1SAV: el registro 1 del VDP
	ld a,002h		;8520
	ld ix,0005fh		;8522   ; CHGMOD: cambia de pantalla
	call llama_bios		;8526   ; la rutina IX de la BIOS
	ld hl,00000h		;8529
	ld bc,01800h		;852c
	ld a,000h		;852f
	ld ix,00056h		;8531   ; FILVRM: llena un trozo de VRAM
	call llama_bios		;8535   ; la rutina IX de la BIOS
	ld hl,02000h		;8538
	ld bc,01800h		;853b
	ld a,0e0h		;853e
	ld ix,00056h		;8540   ; FILVRM: llena un trozo de VRAM
	jp llama_bios		;8544   ; la rutina IX de la BIOS
quita_el_ret:		; Enciende el gancho, y prepara la tabla de dar la vuelta
	ld a,000h		;8547   ; 0, para el ret del gancho
	ld (08222h),a		;8549   ; guarda el ret del gancho
	jp copia_la_tabla		;854c   ; la de dar la vuelta a un byte, a 0x9F00
pon_pantalla:		; Colores, SCREEN 2 e interrupciones
	ld a,000h		;854f
	call color_del_borde		;8551   ; CHGCLR
	call pon_screen_2		;8554   ; SCREEN 2, con los puntos y los colores borrados
	jp pon_gancho		;8557   ; los dos ganchos de la interrupcion
borra_de_a:		; De DE a HL, a cero
	or a			;855a   ; sin acarreo, para restar bien
	sbc hl,de		;855b   ; HL - DE
	ld c,l			;855d
	ld b,h			;855e
	dec bc			;855f   ; BC, al byte de antes
	push de			;8560   ; DE pasa a HL
	pop hl			;8561   ; y ya esta en HL
	ld (hl),000h		;8562
	inc de			;8564   ; DE al byte siguiente, para la proxima
	ldir		;8565   ; copia BC bytes de HL a DE
	ret			;8567   ; fin de borra_de_a
copia_la_tabla:		; La de dar la vuelta a un byte, a 0x9F00
	ld hl,09394h		;8568   ; la tabla de dar la vuelta
	ld de,09f00h		;856b   ; la tabla de dar la vuelta, copiada
	ld bc,00100h		;856e   ; 256 bytes
	ldir		;8571   ; copia la tabla de dar la vuelta en: la tabla de dar la vuelta, copiada
	ret			;8573   ; fin de copia_la_tabla

; ----------------------------------------------------------------------
; DATOS relleno_1: Los colores del cuadro, de 0x84E8 a 0x8768: al empezar a
;   pintar se borran tambien las rutinas del arranque
;   0x8574..0x8772  (510 bytes)
DATA_relleno_1:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8574  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8584  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8594  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 85a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 85b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 85c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 85d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 85e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 85f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8604  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8614  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8624  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8634  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8644  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8654  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8664  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8674  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8684  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8694  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 86a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 86b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 86c4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 86d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 86e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 86f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8704  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8714  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8724  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8734  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8744  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8754  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8764  ..............

; ======================================================================
; CODIGO 0x8772..0x8869  (247 bytes)
; ======================================================================


pinta_dibujo_a_pantalla:		; Puntos y colores, en B y C
	ld (08b2ah),bc		;8772   ; guarda linea donde se pinta
	push hl			;8776   ; guarda HL mientras llama a dir_vram
	call dir_vram		;8777   ; DE, la direccion de B y C en la pantalla
	pop hl			;877a   ; HL otra vez, como en 0x8776
	ld b,(hl)			;877b
	inc hl			;877c   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;877d
	inc hl			;877e   ; HL al byte siguiente, para la proxima
	push bc			;877f   ; guarda BC mientras llama a copia_salteado y linea_de_abajo
pinta_dibujo_a_pantalla_1:
	push bc			;8780   ; guarda BC mientras llama a copia_salteado y linea_de_abajo
	push de			;8781   ; guarda DE mientras llama a copia_salteado
	call copia_salteado		;8782   ; A bytes a la VRAM, uno cada ocho
	pop de			;8785   ; DE otra vez: HL, la linea siguiente de la pantalla
	ex de,hl			;8786   ; HL pasa a DE: A bytes a la VRAM, uno cada ocho
	call linea_de_abajo		;8787   ; HL, la linea siguiente de la pantalla
	ex de,hl			;878a   ; HL pasa a DE: HL, la linea siguiente de la pantalla
	pop bc			;878b   ; BC otra vez: linea donde se pinta
	dec c			;878c   ; columna: una menos
	jr nz,pinta_dibujo_a_pantalla_1		;878d   ; no: atras, a 0x8780: A bytes a la VRAM, uno cada ocho
	push hl			;878f   ; guarda HL mientras llama a dir_color
	ld bc,(08b2ah)		;8790   ; linea donde se pinta
	ld a,b			;8794   ; linea donde se pinta, byte alto, a A
	and 0f8h		;8795   ; linea donde se pinta, byte alto: solo los bits de 0xF8
	call dir_color		;8797   ; DE, la direccion de B y C en los colores
	pop hl			;879a   ; HL otra vez, como en 0x878F
	pop bc			;879b   ; BC otra vez, como en 0x877F
	srl c		;879c   ; entre 8: DE, la direccion de B y C en los colores
	srl c		;879e   ; entre 8: DE, la direccion de B y C en los colores
	srl c		;87a0   ; entre 8: DE, la direccion de B y C en los colores
	ex de,hl			;87a2   ; HL pasa a DE, y al reves
pinta_dibujo_a_pantalla_2:
	push bc			;87a3   ; guarda BC mientras llama a ocho_colores
	push hl			;87a4   ; guarda HL mientras llama a ocho_colores
pinta_dibujo_a_pantalla_3:
	ld a,(de)			;87a5   ; lee el byte que toca
	inc de			;87a6   ; DE al byte siguiente, para la proxima
	call ocho_colores		;87a7   ; ocho lineas del mismo color
	ld a,l			;87aa
	add a,008h		;87ab   ; A + 8
	ld l,a			;87ad
	djnz pinta_dibujo_a_pantalla_3		;87ae   ; repite desde 0x87A5, B vueltas: ocho lineas del mismo color
	pop hl			;87b0   ; HL otra vez, como en 0x87A4
	inc h			;87b1
	pop bc			;87b2   ; BC otra vez, como en 0x87A3
	dec c			;87b3
	jr nz,pinta_dibujo_a_pantalla_2		;87b4   ; no: atras, a 0x87A3: ocho lineas del mismo color
	ret			;87b6   ; fin de pinta_dibujo_a_pantalla
ocho_colores:		; Ocho lineas del mismo color
	di			;87b7   ; sin interrupciones mientras: al VDP
	ex af,af'			;87b8   ; guarda A en el otro juego: al VDP
	ld a,l			;87b9
	and 0f8h		;87ba   ; A: solo los bits de 0xF8
	out (099h),a		;87bc   ; al VDP
	ld a,h			;87be
	and 03fh		;87bf   ; solo 14 bits de direccion
	or 040h		;87c1   ; bit 6: es para escribir
	out (099h),a		;87c3   ; al VDP
	ex af,af'			;87c5   ; recupera el A guardado: a la VRAM
	out (098h),a		;87c6   ; a la VRAM
	ex (sp),hl			;87c8   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;87c9   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;87ca   ; a la VRAM
	ex (sp),hl			;87cc   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;87cd   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;87ce   ; a la VRAM
	ex (sp),hl			;87d0   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;87d1   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;87d2   ; a la VRAM
	ex (sp),hl			;87d4   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;87d5   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;87d6   ; a la VRAM
	ex (sp),hl			;87d8   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;87d9   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;87da   ; a la VRAM
	ex (sp),hl			;87dc   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;87dd   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;87de   ; a la VRAM
	ex (sp),hl			;87e0   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;87e1   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;87e2   ; a la VRAM
	ei			;87e4   ; vuelven las interrupciones, y con ellas la musica
	ret			;87e5   ; fin de ocho_colores
copia_salteado:		; A bytes a la VRAM, uno cada ocho
	di			;87e6   ; sin interrupciones mientras: al VDP
	ld a,b			;87e7
	ld bc,00008h		;87e8
	ex de,hl			;87eb   ; HL pasa a DE, y al reves
copia_salteado_1:
	ex af,af'			;87ec   ; guarda A en el otro juego: al VDP
	ld a,l			;87ed
	out (099h),a		;87ee   ; al VDP
	ld a,h			;87f0
	and 03fh		;87f1   ; solo 14 bits de direccion
	or 040h		;87f3   ; bit 6: es para escribir
	out (099h),a		;87f5   ; al VDP
	ex (sp),hl			;87f7   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;87f8   ; tiempo muerto: el VDP no va mas deprisa
	ld a,(de)			;87f9   ; lee el byte que toca: a la VRAM
	out (098h),a		;87fa   ; a la VRAM
	add hl,bc			;87fc   ; HL + BC
	ex af,af'			;87fd   ; recupera el A guardado
	inc de			;87fe   ; DE al byte siguiente, para la proxima
	dec a			;87ff
	jr nz,copia_salteado_1		;8800   ; no: atras, a 0x87EC: al VDP
	ex de,hl			;8802   ; HL pasa a DE, y al reves
	ei			;8803   ; vuelven las interrupciones, y con ellas la musica
	ret			;8804   ; fin de copia_salteado
pinta_el_marcador:		; El panel de arriba
	ld hl,08f12h		;8805   ; el panel de arriba
	ld b,000h		;8808   ; 0 vueltas
	ld c,000h		;880a   ; columna: 0
	call pinta_dibujo_a_pantalla		;880c   ; puntos y colores, en B y C
colores_de_la_pista:		; El fondo, de color
	ld b,020h		;880f   ; 32 vueltas
	ld c,000h		;8811   ; columna: 0
	call dir_color		;8813   ; DE, la direccion de B y C en los colores
	ld bc,01400h		;8816
	out (099h),a		;8819   ; al VDP
	ld a,d			;881b   ; la direccion de la VRAM, byte alto
	and 03fh		;881c   ; solo 14 bits de direccion
	or 040h		;881e   ; bit 6: es para escribir
	out (099h),a		;8820   ; al VDP
	ex (sp),hl			;8822   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8823   ; tiempo muerto: el VDP no va mas deprisa
colores_de_la_pista_1:
	ld a,00ah		;8824
	out (098h),a		;8826   ; a la VRAM
	dec bc			;8828   ; BC, al byte de antes
	ld a,c			;8829
	or b			;882a
	jr nz,colores_de_la_pista_1		;882b   ; no: atras, a 0x8824: a la VRAM
	ei			;882d   ; vuelven las interrupciones, y con ellas la musica
	ret			;882e   ; fin de colores_de_la_pista
llena_un_rectangulo:		; B y C de medidas, con A
	push bc			;882f   ; guarda BC mientras llama a a_vram y linea_de_abajo
	ld e,a			;8830
	srl b		;8831   ; B: entre 2
llena_un_rectangulo_1:
	push bc			;8833   ; guarda BC mientras llama a a_vram y linea_de_abajo
	push af			;8834   ; guarda A y banderas mientras llama a a_vram y linea_de_abajo
	push hl			;8835   ; guarda HL mientras llama a a_vram
	ld de,00008h		;8836
llena_un_rectangulo_2:
	call a_vram		;8839   ; A en la direccion HL de la VRAM
	add hl,de			;883c   ; HL + DE
	djnz llena_un_rectangulo_2		;883d   ; repite desde 0x8839, B vueltas: A en la direccion HL de la VRAM
	pop hl			;883f   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8840   ; HL, la linea siguiente de la pantalla
	pop af			;8843   ; A y banderas otra vez, como en 0x8834
	pop bc			;8844   ; BC otra vez, como en 0x8833
	dec c			;8845
	jr nz,llena_un_rectangulo_1		;8846   ; no: atras, a 0x8833: A en la direccion HL de la VRAM
	pop bc			;8848   ; BC otra vez, como en 0x882F
	ret			;8849   ; fin de llena_un_rectangulo
colorea_un_rectangulo:		; B y C de medidas, con A
	push ix		;884a   ; guarda IX mientras llama a llama_bios
	push bc			;884c   ; guarda BC mientras llama a llama_bios
	sla b		;884d   ; B: x 2
	sla b		;884f   ; B: x 2
colorea_un_rectangulo_1:
	push bc			;8851   ; guarda BC mientras llama a llama_bios
	push hl			;8852   ; guarda HL mientras llama a llama_bios
	push af			;8853   ; guarda A y banderas mientras llama a llama_bios
	ld c,b			;8854
	ld b,000h		;8855
	ld ix,00056h		;8857   ; FILVRM: llena un trozo de VRAM
	call llama_bios		;885b   ; la rutina IX de la BIOS
	pop af			;885e   ; A y banderas otra vez, como en 0x8853
	pop hl			;885f   ; HL otra vez, como en 0x8852
	inc h			;8860
	pop bc			;8861   ; BC otra vez, como en 0x8851
	dec c			;8862
	jr nz,colorea_un_rectangulo_1		;8863   ; no: atras, a 0x8851
	pop bc			;8865   ; BC otra vez, como en 0x884C
	pop ix		;8866   ; IX otra vez, como en 0x884A
	ret			;8868   ; fin de colorea_un_rectangulo

; ----------------------------------------------------------------------
; DATOS suelto_suma_32: BC mas 32; nadie lo llama
;   0x8869..0x8870  (7 bytes)
DATA_suelto_suma_32:
	defb 0c5h,001h,020h,000h,009h,0c1h,0c9h	; 8869

; ======================================================================
; CODIGO 0x8870..0x8ad5  (613 bytes)
; ======================================================================


linea_de_abajo:		; HL, la linea siguiente de la pantalla
	inc l			;8870
	ld a,l			;8871
	and 007h		;8872   ; A: solo los bits de 7
	ret nz			;8874   ; sale de linea_de_abajo si no es cero
	dec l			;8875
	ld a,l			;8876
	and 0f8h		;8877   ; A: solo los bits de 0xF8
	ld l,a			;8879
	inc h			;887a
	ret			;887b   ; fin de linea_de_abajo
escribe_numero:		; HL, con las cifras que siguen a la E
	push ix		;887c   ; guarda IX mientras llama a a_decimal y escribe_cifras
	push bc			;887e   ; guarda BC mientras llama a a_decimal
	push de			;887f   ; guarda DE mientras llama a a_decimal
	call a_decimal		;8880   ; HL en cinco cifras
	pop de			;8883   ; DE otra vez: las cifras, hasta
	pop bc			;8884   ; BC otra vez: las cifras, hasta
	add ix,de		;8885   ; IX + DE
	call escribe_cifras		;8887   ; las cifras, hasta el 0xFF
	pop ix		;888a   ; IX otra vez, como en 0x887C
	ret			;888c   ; fin de escribe_numero
escribe_cifras:		; Las cifras, hasta el 0xFF
	ld a,(ix+000h)		;888d   ; la cifra
	bit 7,a		;8890   ; bit 7 de la cifra?
	ret nz			;8892   ; sale de escribe_cifras si no es cero: la cifra
	add a,a			;8893   ; x 8: la cifra
	add a,a			;8894   ; x 8: la cifra
	add a,a			;8895   ; x 8: la cifra
	ld e,a			;8896   ; la cifra + la cifra + la + la cifra + la cifra +, a E
	ld d,000h		;8897   ; D a cero: solo cuenta E
	ld hl,0012bh		;8899   ; los dibujos de las cifras
	add hl,de			;889c   ; los dibujos de las cifras + DE
	push bc			;889d   ; guarda BC mientras llama a pinta_cifra
	call pinta_cifra		;889e   ; el dibujo, en su sitio de la VRAM
	pop bc			;88a1   ; BC otra vez, como en 0x889D
	ld a,008h		;88a2
	add a,c			;88a4
	ld c,a			;88a5
	inc ix		;88a6   ; IX al byte siguiente
	jr escribe_cifras		;88a8   ; las cifras, hasta el 0xFF
pinta_cifra:		; El dibujo, en su sitio de la VRAM
	push hl			;88aa   ; guarda HL mientras llama a dir_vram
	call dir_vram		;88ab   ; DE, la direccion de B y C en la pantalla
	pop hl			;88ae   ; HL otra vez, como en 0x88AA
	jp pinta_cifra_1		;88af   ; adelante, a 0x88B2: 8 vueltas
pinta_cifra_1:
	ld b,008h		;88b2   ; 8 vueltas
	ex de,hl			;88b4   ; HL pasa a DE: 8 vueltas
pinta_cifra_2:
	ld a,(de)			;88b5   ; lee el byte que toca: A en la direccion HL de la VRAM
	call a_vram		;88b6   ; A en la direccion HL de la VRAM
	inc de			;88b9   ; DE al byte siguiente, para la proxima
	call linea_de_abajo		;88ba   ; HL, la linea siguiente de la pantalla
	djnz pinta_cifra_2		;88bd   ; repite desde 0x88B5, 8 vueltas: A en la direccion HL de la VRAM
	ret			;88bf   ; fin de pinta_cifra
pide_teclas_1:		; ARRIBA, ABAJO, IZQUIERDA, DERECHA y DISPARO
	call teclas_del_menu		;88c0   ; los cursores y el disparo
	jr nz,pide_teclas_1		;88c3   ; no: ARRIBA, ABAJO, IZQUIERDA, DERECHA y DISPARO
	ld a,068h		;88c5
	ld c,030h		;88c7
	ld ix,00f5fh		;88c9   ; las teclas del 1, desde la primera
	jr pide_teclas_2_1		;88cd   ; adelante, a 0x88DC: los nombres de las cinco teclas
pide_teclas_2:		; Lo mismo, para el jugador 2
	call teclas_del_menu		;88cf   ; los cursores y el disparo
	jr nz,pide_teclas_2		;88d2   ; no: lo mismo, para el jugador 2
	ld a,068h		;88d4
	ld c,030h		;88d6   ; columna: 0x30
	ld ix,00f6eh		;88d8   ; las teclas del 2, desde la primera
pide_teclas_2_1:
	ld hl,01108h		;88dc   ; los nombres de las cinco teclas
	ld b,005h		;88df   ; 5 vueltas
pide_teclas_2_2:
	push af			;88e1   ; guarda A y banderas mientras llama a dir_vram y pinta_recuadro
	push bc			;88e2   ; guarda BC mientras llama a dir_vram y pinta_recuadro
	ld e,(hl)			;88e3   ; E, byte bajo de los nombres de las cinco teclas
	inc hl			;88e4   ; HL al byte siguiente de los nombres de las cinco teclas
	ld d,(hl)			;88e5   ; D, byte alto de los nombres de las cinco teclas
	inc hl			;88e6   ; HL al byte siguiente de los nombres de las cinco teclas
	push hl			;88e7   ; guarda HL mientras llama a dir_vram y pinta_recuadro
	push ix		;88e8   ; guarda IX mientras llama a dir_vram y pinta_recuadro
	push de			;88ea   ; guarda DE, que saldra en IY
	ld b,a			;88eb   ; linea para dir_vram
	call dir_vram		;88ec   ; DE, la direccion de B y C en la pantalla
	ld (08af6h),de		;88ef   ; guarda donde va la letra
	ld ix,00f78h		;88f3   ; el recuadro del menu
	call pinta_recuadro		;88f7   ; sus rectangulos, y su color
	pop iy		;88fa   ; IY, con lo que habia en DE
	call escribe		;88fc   ; un texto con sus ordenes, hasta el cero
	call espera_una_tecla		;88ff   ; A, cual
	pop ix		;8902   ; IX otra vez: la tecla
	ld (ix+000h),a		;8904   ; guarda la tecla
	inc ix		;8907   ; IX al byte siguiente
	inc ix		;8909   ; IX al byte siguiente
	pop hl			;890b   ; HL otra vez, como en 0x88E7
	pop bc			;890c   ; BC otra vez, como en 0x88E2
	pop af			;890d   ; A y banderas otra vez, como en 0x88E1
	djnz pide_teclas_2_2		;890e   ; repite desde 0x88E1, 5 vueltas
	ret			;8910   ; fin de pide_teclas_2
espera_una_tecla:		; A, cual
	call lee_el_teclado		;8911   ; las nueve filas, a la memoria
	xor a			;8914   ; A a cero, para NZ si lo esta la tecla A
espera_una_tecla_1:
	push af			;8915   ; guarda A y banderas mientras llama a esta_pulsada
	call esta_pulsada		;8916   ; NZ si lo esta la tecla A
	jr nz,espera_una_tecla_2		;8919   ; no: adelante, a 0x8923: todas
	pop af			;891b   ; A y banderas otra vez, como en 0x8915
	inc a			;891c
	cp 048h		;891d   ; 0x48?
	jr z,espera_una_tecla		;891f   ; si: A, cual
	jr espera_una_tecla_1		;8921   ; atras, a 0x8915: NZ si lo esta la tecla A
espera_una_tecla_2:
	call espera_que_suelten		;8923   ; todas
	pop af			;8926   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;8927   ; fin de espera_una_tecla
espera_que_suelten:		; Todas
	call lee_el_teclado		;8928   ; las nueve filas, a la memoria
	xor a			;892b   ; A a cero, para NZ si lo esta la tecla A
espera_que_suelten_1:
	push af			;892c   ; guarda A y banderas mientras llama a esta_pulsada
	call esta_pulsada		;892d   ; NZ si lo esta la tecla A
	jr nz,espera_que_suelten_2		;8930   ; no: adelante, a 0x8939
	pop af			;8932   ; A y banderas otra vez, como en 0x892C
	inc a			;8933
	cp 048h		;8934   ; 0x48?
	jr nz,espera_que_suelten_1		;8936   ; no: atras, a 0x892C: NZ si lo esta la tecla A
	ret			;8938   ; fin de espera_que_suelten
espera_que_suelten_2:
	pop af			;8939   ; saca A y banderas, que se guardo antes de llegar aqui
	jr espera_que_suelten		;893a   ; todas
espera_y_suelta:		; Una tecla del menu, y a que la suelten
	call teclas_del_menu		;893c   ; los cursores y el disparo
	jr nz,espera_y_suelta		;893f   ; no: una tecla del menu, y a que la suelten
espera_y_suelta_1:
	call teclas_del_menu		;8941   ; los cursores y el disparo
	jr z,espera_y_suelta_1		;8944   ; si: atras, a 0x8941: los cursores y el disparo
	ld (08aedh),a		;8946   ; guarda las teclas del menu
	ret			;8949   ; fin de espera_y_suelta
teclas_del_menu:		; Los cursores y el disparo
	ld e,000h		;894a
	ld hl,00f53h		;894c   ; las teclas de los menus
	call lee_teclas		;894f   ; A, las teclas de la lista HL
	or a			;8952   ; sin acarreo; Z si A es cero
	ret			;8953   ; fin de teclas_del_menu
nada_4:		; Un ret: aqui iba algo entre aviso y aviso
	ret			;8954   ; aqui iba algo entre aviso y aviso
borra_la_pantalla:		; Puntos y colores
	ld de,00000h		;8955   ; donde: 0
	ld bc,01800h		;8958   ; cuantos bytes: 0x1800
	call borra_vram		;895b   ; BC bytes desde DE, a cero
	ld de,02000h		;895e
	ld bc,01800h		;8961
borra_vram:		; BC bytes desde DE, a cero
	xor a			;8964   ; A a cero, y sin acarreo
llena_vram:		; BC bytes desde DE, con A
	push af			;8965   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	di			;8966   ; sin interrupciones mientras: al VDP
	ld a,e			;8967   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8968   ; al VDP
	ld a,d			;896a   ; la direccion de la VRAM, byte alto
	and 03fh		;896b   ; solo 14 bits de direccion
	or 040h		;896d   ; bit 6: es para escribir
	out (099h),a		;896f   ; al VDP
	ex (sp),hl			;8971   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8972   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;8973   ; A y banderas otra vez: a la VRAM
	ld e,a			;8974
llena_vram_1:
	ld a,e			;8975
	out (098h),a		;8976   ; a la VRAM
	dec bc			;8978   ; BC, al byte de antes
	ld a,c			;8979
	or b			;897a
	jr nz,llena_vram_1		;897b   ; no: atras, a 0x8975: a la VRAM
	ei			;897d   ; vuelven las interrupciones, y con ellas la musica
	ret			;897e   ; fin de llena_vram
ensenia_cartel:		; El recuadro y el texto de HL
	push ix		;897f   ; guarda IX mientras llama a recuadro_y_texto
	push iy		;8981   ; guarda IY mientras llama a recuadro_y_texto
	push hl			;8983   ; HL pasa a IX
	pop ix		;8984   ; y ya esta en IX
	call recuadro_y_texto		;8986   ; uno, y despues el otro
	pop iy		;8989   ; IY otra vez, como en 0x8981
	pop ix		;898b   ; IX otra vez, como en 0x897F
	ret			;898d   ; fin de ensenia_cartel
recuadro_y_texto:		; Uno, y despues el otro
	push ix		;898e   ; guarda IX mientras llama a pinta_recuadro
	ld l,(ix+000h)		;8990   ; el recuadro
	ld h,(ix+001h)		;8993   ; el recuadro, byte alto
	push hl			;8996   ; HL pasa a IX
	pop ix		;8997   ; y ya esta en IX
	call pinta_recuadro		;8999   ; sus rectangulos, y su color
	pop ix		;899c   ; IX otra vez: el texto
	ld l,(ix+002h)		;899e   ; el texto
	ld h,(ix+003h)		;89a1   ; el texto, byte alto
	push hl			;89a4   ; HL pasa a IY
	pop iy		;89a5   ; y ya esta en IY
	call escribe		;89a7   ; un texto con sus ordenes, hasta el cero
	ret			;89aa   ; fin de recuadro_y_texto
pinta_recuadro:		; Sus rectangulos, y su color
	ld a,(ix+000h)		;89ab   ; linea, o cuantos son
	or a			;89ae   ; linea, o cuantos son: es cero?
	ret z			;89af   ; sale de pinta_recuadro si es cero: linea, o cuantos son
	ld b,a			;89b0   ; linea, o cuantos son, a B
	inc ix		;89b1   ; IX al byte siguiente
	push bc			;89b3   ; guarda BC mientras llama a color_del_recuadro
	call color_del_recuadro		;89b4   ; todo del color que toca
	pop bc			;89b7   ; BC otra vez: de los que forman el recuadro
pinta_recuadro_1:
	push bc			;89b8   ; guarda BC mientras llama a un_rectangulo
	call un_rectangulo		;89b9   ; de los que forman el recuadro
	ld bc,00005h		;89bc   ; 5: para sumarlo
	add ix,bc		;89bf   ; IX, 5 mas: a lo que sigue
	pop bc			;89c1   ; BC otra vez, como en 0x89B8
	djnz pinta_recuadro_1		;89c2   ; repite desde 0x89B8, B vueltas: de los que forman el recuadro
	ret			;89c4   ; fin de pinta_recuadro
un_rectangulo:		; De los que forman el recuadro
	ld b,(ix+000h)		;89c5   ; linea, o cuantos son
	ld c,(ix+001h)		;89c8   ; columna
	call dir_vram		;89cb   ; DE, la direccion de B y C en la pantalla
	ex de,hl			;89ce   ; HL pasa a DE: DE, la direccion de B y C en la pantalla
	ld b,(ix+002h)		;89cf   ; alto y ancho
	ld c,(ix+003h)		;89d2   ; alto y ancho
	ld a,(ix+004h)		;89d5   ; con que se llena
	jp llena_un_rectangulo		;89d8   ; B y C de medidas, con A
color_del_recuadro:		; Todo del color que toca
	ld b,(ix+000h)		;89db   ; linea, o cuantos son
	ld c,(ix+001h)		;89de   ; columna
	call dir_color		;89e1   ; DE, la direccion de B y C en los colores
	ex de,hl			;89e4   ; HL pasa a DE: DE, la direccion de B y C en los colores
	ld b,(ix+002h)		;89e5   ; alto y ancho
	ld c,(ix+003h)		;89e8   ; alto y ancho
	srl c		;89eb   ; entre 8: alto y ancho
	srl c		;89ed   ; entre 8: alto y ancho
	srl c		;89ef   ; entre 8: alto y ancho
	ld a,(08c31h)		;89f1   ; el color de los recuadros
	jp colorea_un_rectangulo		;89f4   ; B y C de medidas, con A
escribe:		; Un texto con sus ordenes, hasta el cero
	ld a,(iy+000h)		;89f7   ; la letra, o una orden
	or a			;89fa   ; la letra, o una orden: es cero?
	ret z			;89fb   ; sale de escribe si es cero: la letra, o una orden
	cp 0ffh		;89fc   ; es 0xFF?
	jr nz,escribe_1		;89fe   ; no: adelante, a 0x8A05: donde va la letra
	call orden_de_sitio		;8a00   ; 0xFF
	jr escribe		;8a03   ; un texto con sus ordenes, hasta el cero
escribe_1:
	ld de,(08af6h)		;8a05   ; donde va la letra
	call escribe_letra		;8a09   ; la letra A, al doble
	ld de,(08af6h)		;8a0c   ; donde va la letra
	ld hl,00010h		;8a10   ; 0x0010: a lo que se suma
	add hl,de			;8a13   ; 0x0010: a lo que se suma + donde va la letra
	ld (08af6h),hl		;8a14   ; guarda donde va la letra
	inc iy		;8a17   ; IY al byte siguiente
	jr escribe		;8a19   ; un texto con sus ordenes, hasta el cero
orden_de_sitio:		; 0xFF: la linea y la columna
	ld b,(iy+001h)		;8a1b   ; la linea, o el color
	ld c,(iy+002h)		;8a1e   ; la columna
	ld de,00003h		;8a21   ; 3: para sumarlo
	add iy,de		;8a24   ; IY, 3 mas: a lo que sigue
	call dir_vram		;8a26   ; DE, la direccion de B y C en la pantalla
	ld (08af6h),de		;8a29   ; guarda donde va la letra
	ret			;8a2d   ; fin de orden_de_sitio
escribe_letra:		; La letra A, al doble
	call busca_letra		;8a2e   ; HL, su dibujo
	jp pinta_al_doble		;8a31   ; dieciseis por dieciseis
busca_letra:		; HL, su dibujo
	cp 020h		;8a34   ; 0x20?
	jr z,dibujo_de_letra_1_1		;8a36   ; si: adelante, a 0x8A56: el dibujo del espacio
	cp 03ah		;8a38   ; 0x3A?
	jr nz,dibujo_de_letra		;8a3a   ; no: HL, el dibujo de la letra A
	ld a,05bh		;8a3c
dibujo_de_letra:		; HL, el dibujo de la letra A
	ld h,000h		;8a3e   ; H a cero, para multiplicar solo L
	cp 041h		;8a40   ; 0x41?
	jr nc,dibujo_de_letra_1		;8a42   ; no: las letras, detras de las cifras
	ld bc,0012bh		;8a44   ; los dibujos de las cifras
	sub 030h		;8a47   ; A - 0x30
dibujo_de_letra_2:
	ld l,a			;8a49
	add hl,hl			;8a4a   ; HL x 2, y quedan 2
	add hl,hl			;8a4b   ; HL x 2, y quedan 1
	add hl,hl			;8a4c   ; HL x 2, y ya esta
	add hl,bc			;8a4d   ; HL + los dibujos de las cifras
	ret			;8a4e   ; fin de dibujo_de_letra
dibujo_de_letra_1:		; Las letras, detras de las cifras
	sub 041h		;8a4f   ; A - 0x41
	ld bc,0017bh		;8a51   ; los dibujos de las letras
	jr dibujo_de_letra_2		;8a54   ; atras, a 0x8A49
dibujo_de_letra_1_1:
	ld hl,00123h		;8a56   ; el dibujo del espacio
	ret			;8a59   ; fin de dibujo_de_letra_1
pinta_al_doble:		; Dieciseis por dieciseis
	ld de,(08af6h)		;8a5a   ; donde va la letra
	ex de,hl			;8a5e   ; HL pasa a DE: donde va la letra
	ld b,008h		;8a5f   ; 8 vueltas
pinta_al_doble_1:
	push bc			;8a61   ; guarda BC mientras llama a media_letra y otra_media_letra
	push hl			;8a62   ; guarda HL mientras llama a media_letra y otra_media_letra
	call media_letra		;8a63   ; la mitad izquierda, al doble y del reves
	ld bc,00008h		;8a66   ; 8: para sumarlo
	add hl,bc			;8a69   ; HL + 8: para sumarlo
	call otra_media_letra		;8a6a   ; la mitad derecha
	pop hl			;8a6d   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8a6e   ; HL, la linea siguiente de la pantalla
	pop bc			;8a71   ; BC otra vez: la mitad izquierda, al doble y del reves
	push bc			;8a72   ; guarda BC mientras llama a media_letra y otra_media_letra
	push hl			;8a73   ; guarda HL mientras llama a media_letra y otra_media_letra
	call media_letra		;8a74   ; la mitad izquierda, al doble y del reves
	ld bc,00008h		;8a77   ; 8: para sumarlo
	add hl,bc			;8a7a   ; HL + 8: para sumarlo
	call otra_media_letra		;8a7b   ; la mitad derecha
	inc de			;8a7e   ; DE al byte siguiente, para la proxima
	pop hl			;8a7f   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8a80   ; HL, la linea siguiente de la pantalla
	pop bc			;8a83   ; BC otra vez, como en 0x8A72
	djnz pinta_al_doble_1		;8a84   ; repite desde 0x8A61, 8 vueltas: la mitad izquierda, al doble y del reves
	ret			;8a86   ; fin de pinta_al_doble
media_letra:		; La mitad izquierda, al doble y del reves
	ld a,(de)			;8a87   ; lee el byte que toca
	and 0f0h		;8a88   ; A: solo los bits de 0xF0
	ld b,004h		;8a8a   ; 4 vueltas
	ld c,a			;8a8c
	xor a			;8a8d   ; A a cero, y sin acarreo
media_letra_1:
	rl c		;8a8e   ; C: a la izquierda, con el acarreo
	jr nc,media_letra_2		;8a90   ; no: adelante, a 0x8A9A: A en la direccion HL de la VRAM
	scf			;8a92   ; acarreo: media_letra dice que no
	rla			;8a93   ; A: a la izquierda, con el acarreo
	scf			;8a94   ; acarreo: media_letra dice que no
	rla			;8a95   ; A: a la izquierda, con el acarreo
	djnz media_letra_1		;8a96   ; repite desde 0x8A8E, 4 vueltas
	jr media_letra_3		;8a98   ; adelante, a 0x8A9E: A en la direccion HL de la VRAM
media_letra_2:
	rlca			;8a9a   ; A: gira a la izquierda
	rlca			;8a9b   ; A: gira a la izquierda
	djnz media_letra_1		;8a9c   ; repite desde 0x8A8E, 4 vueltas
media_letra_3:
	xor 0ffh		;8a9e   ; A, con los bits de 0xFF del reves
	call a_vram		;8aa0   ; A en la direccion HL de la VRAM
	ret			;8aa3   ; fin de media_letra
otra_media_letra:		; La mitad derecha
	ld a,(de)			;8aa4   ; lee el byte que toca
	rlca			;8aa5   ; A: gira a la izquierda
	rlca			;8aa6   ; A: gira a la izquierda
	rlca			;8aa7   ; A: gira a la izquierda
	rlca			;8aa8   ; A: gira a la izquierda
	and 0f0h		;8aa9   ; A: solo los bits de 0xF0
	ld b,004h		;8aab   ; 4 vueltas
	ld c,a			;8aad
	xor a			;8aae   ; A a cero, y sin acarreo
otra_media_letra_1:
	rl c		;8aaf   ; C: a la izquierda, con el acarreo
	jr nc,otra_media_letra_2		;8ab1   ; no: adelante, a 0x8ABB: A en la direccion HL de la VRAM
	scf			;8ab3   ; acarreo: otra_media_letra dice que no
	rla			;8ab4   ; A: a la izquierda, con el acarreo
	scf			;8ab5   ; acarreo: otra_media_letra dice que no
	rla			;8ab6   ; A: a la izquierda, con el acarreo
	djnz otra_media_letra_1		;8ab7   ; repite desde 0x8AAF, 4 vueltas
	jr otra_media_letra_3		;8ab9   ; adelante, a 0x8ABF: A en la direccion HL de la VRAM
otra_media_letra_2:
	rlca			;8abb   ; A: gira a la izquierda
	rlca			;8abc   ; A: gira a la izquierda
	djnz otra_media_letra_1		;8abd   ; repite desde 0x8AAF, 4 vueltas
otra_media_letra_3:
	xor 0ffh		;8abf   ; A, con los bits de 0xFF del reves
	call a_vram		;8ac1   ; A en la direccion HL de la VRAM
	ret			;8ac4   ; fin de otra_media_letra
cuenta_los_cuadros:		; Una cuenta atras que nadie pone
	ld a,(08ea6h)		;8ac5   ; cuenta atras que nadie pone
	or a			;8ac8   ; cuenta atras que nadie pone: es cero?
	jr z,cuenta_los_cuadros_1		;8ac9   ; si: adelante, a 0x8ACF
	dec a			;8acb   ; cuenta atras que nadie pone - 1
	ld (08ea6h),a		;8acc   ; guarda cuenta atras que nadie pone
cuenta_los_cuadros_1:
	rst 38h			;8acf
	rst 38h			;8ad0
	rst 38h			;8ad1
	rst 38h			;8ad2
	rst 38h			;8ad3
nada_3:		; Un ret: no hace nada
	ret			;8ad4   ; el sitio del quinto byte del gancho

; ----------------------------------------------------------------------
; DATOS variables: Las del juego, y las fichas; en la cinta, casi todo 0xFF
;   0x8ad5..0x8f12  (1085 bytes)
DATA_variables:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ad5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ae5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8af5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b05  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b15  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b75  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b85  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ba5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8bb5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8bc5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8bd5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8be5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8bf5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c05  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c15  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 8c25  ................
	defb 000h,000h,000h,001h,000h,000h,001h,000h,000h,032h,004h,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c35  .........2......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c75  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c85  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ca5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cb5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cc5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cd5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ce5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8cf5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d05  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d15  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d75  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d85  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d95  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8da5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8db5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dc5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8dd5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8de5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8df5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e05  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e15  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e55  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e65  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e75  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e85  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e95  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ea5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8eb5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ec5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 8ed5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ee5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; 8ef5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f05  .............

; ----------------------------------------------------------------------
; DATOS marcador: El panel de arriba: treinta y dos columnas por treinta y dos
;   lineas, y los colores
;   0x8f12..0x9394  (1154 bytes)
DATA_marcador:
	defb 020h,020h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f12    ...@..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f22  ................
	defb 000h,002h,000h,000h,000h,087h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f42  ................
	defb 0ffh,0e1h,000h,000h,000h,090h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f62  ................
	defb 000h,009h,0c0h,000h,000h,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f82  ................
	defb 0ffh,055h,020h,000h,000h,094h,0b0h,000h,000h,000h,008h,000h,000h,000h,008h,008h	; 8f92  .U .............
	defb 0c0h,000h,030h,000h,048h,040h,041h,008h,010h,000h,000h,000h,008h,020h,084h,010h	; 8fa2  ..0.H@A...... ..
	defb 001h,029h,0a0h,000h,000h,002h,093h,0ffh,0ffh,0ffh,0cah,0aah,0abh,0a7h,022h,077h	; 8fb2  .)............"w
	defb 055h,055h,02eh,073h,094h,093h,01ch,0eah,093h,0ffh,0ffh,0ffh,0c9h,02fh,031h,0efh	; 8fc2  UU.s........./1.
	defb 0bdh,055h,03fh,0ffh,0ffh,0f4h,0b1h,0ffh,0ffh,0ffh,089h,055h,049h,024h,036h,055h	; 8fd2  .U?........UI$6U
	defb 04ah,0aah,0a8h,042h,014h,0d2h,094h,099h,051h,0ffh,0ffh,0ffh,0aah,0a9h,049h,022h	; 8fe2  J..B....Q.....I"
	defb 021h,029h,080h,000h,000h,002h,094h,000h,000h,000h,02ah,0aah,0adh,027h,02ah,075h	; 8ff2  !)........*..'*u
	defb 055h,055h,02eh,072h,014h,0b2h,094h,0eah,094h,000h,000h,000h,049h,02fh,079h,0eah	; 9002  UU.r........I/y.
	defb 0bbh,055h,055h,055h,055h,050h,0b2h,0ffh,0ffh,0ffh,049h,055h,04dh,024h,022h,045h	; 9012  .UUUUP....IUM$"E
	defb 04ah,0aah,0a2h,042h,094h,092h,094h,029h,052h,0ffh,0ffh,0ffh,02ah,0a8h,049h,05ah	; 9022  J..B...)R...*.IZ
	defb 0a1h,029h,0aah,0aah,0aah,0aah,094h,0ffh,0ffh,0ffh,02ah,0aah,0adh,027h,02ah,057h	; 9032  .)........*..'*W
	defb 055h,055h,02eh,073h,09ch,093h,01ch,0eah,094h,0ffh,0ffh,0ffh,049h,02bh,049h,02ah	; 9042  UU.s........I+I*
	defb 0bdh,055h,040h,000h,000h,000h,0b2h,0ffh,0ffh,0ffh,049h,050h,00ch,000h,008h,018h	; 9052  .U@.......IP....
	defb 0c0h,00ah,0a1h,000h,042h,008h,042h,015h,052h,0ffh,0ffh,0ffh,02ah,0a3h,000h,000h	; 9062  ....B.B.R...*...
	defb 001h,029h,0bfh,0ffh,0ffh,0f2h,094h,0ffh,0ffh,0ffh,02ah,0afh,0ffh,0ffh,0ffh,0ffh	; 9072  .)........*.....
	defb 0ffh,0f5h,05fh,0ffh,0ffh,0ffh,0ffh,0eah,094h,0ffh,0ffh,0ffh,049h,03fh,0ffh,0ffh	; 9082  .._.........I?..
	defb 0ffh,055h,020h,000h,000h,004h,0b2h,0ffh,0ffh,0ffh,049h,050h,000h,000h,000h,000h	; 9092  .U .......IP....
	defb 000h,00ah,0a0h,010h,000h,000h,008h,015h,052h,0ffh,0ffh,0ffh,02ah,080h,010h,000h	; 90a2  ........R...*...
	defb 009h,029h,020h,000h,000h,082h,094h,0ffh,0ffh,0ffh,02ah,093h,0ffh,0ffh,0ffh,0ffh	; 90b2  .) .......*.....
	defb 0ffh,0c9h,055h,053h,0ffh,0ffh,0cah,0aah,094h,0ffh,0ffh,0ffh,049h,055h,053h,0ffh	; 90c2  ..US........IUS.
	defb 0cbh,055h,0c0h,000h,000h,084h,0b2h,0ffh,0ffh,0ffh,049h,055h,0ffh,0ffh,0ffh,0ffh	; 90d2  .U........IU....
	defb 0ffh,0aah,0aah,091h,0ffh,0ffh,089h,055h,052h,0ffh,0ffh,0ffh,02ah,0aah,091h,0ffh	; 90e2  .......UR...*...
	defb 08bh,029h,000h,000h,000h,08ah,094h,0ffh,0ffh,0ffh,02ah,092h,000h,000h,000h,000h	; 90f2  .)........*.....
	defb 000h,049h,055h,054h,000h,000h,02ah,0aah,094h,0ffh,0ffh,0ffh,049h,055h,054h,000h	; 9102  .IUT..*.....IUT.
	defb 02bh,055h,000h,000h,000h,094h,0b2h,000h,000h,000h,049h,054h,0ffh,0ffh,0ffh,0ffh	; 9112  +U........IT....
	defb 0ffh,02ah,0aah,092h,0ffh,0ffh,049h,055h,052h,000h,000h,000h,02ah,0aah,092h,0ffh	; 9122  .*....IUR...*...
	defb 04bh,029h,000h,000h,000h,08ah,094h,000h,000h,000h,02ah,092h,0ffh,0ffh,0e7h,0ffh	; 9132  K)........*.....
	defb 0ffh,049h,055h,054h,0ffh,0ffh,02ah,0aah,094h,000h,000h,000h,009h,055h,054h,0ffh	; 9142  .IUT..*......UT.
	defb 02bh,055h,0c0h,000h,000h,094h,0b0h,000h,000h,000h,009h,054h,0ffh,0ffh,0ffh,0ffh	; 9152  +U.........T....
	defb 0ffh,02ah,0aah,092h,0ffh,0ffh,049h,055h,050h,000h,000h,000h,00ah,0aah,092h,0ffh	; 9162  .*....IUP.......
	defb 04bh,029h,020h,000h,000h,08ah,090h,000h,000h,000h,00ah,092h,0ffh,0ffh,0ffh,0ffh	; 9172  K) .............
	defb 0ffh,049h,055h,054h,0ffh,0ffh,02ah,0a0h,010h,000h,000h,000h,009h,055h,054h,0ffh	; 9182  .IUT..*......UT.
	defb 02bh,055h,0a0h,000h,000h,004h,0bfh,0ffh,0ffh,0ffh,0f5h,054h,0ffh,0ffh,0ffh,0ffh	; 9192  +U.........T....
	defb 0ffh,02ah,0aah,092h,0ffh,0ffh,049h,05fh,0ffh,0ffh,0ffh,0ffh,0feh,0aah,092h,0ffh	; 91a2  .*....I_........
	defb 04bh,029h,03fh,0ffh,0ffh,0f2h,0a3h,0e0h,0e0h,0c3h,012h,092h,0ffh,0ffh,0e7h,0ffh	; 91b2  K)?.............
	defb 0ffh,049h,055h,054h,0ffh,0ffh,02ah,084h,000h,000h,002h,040h,000h,055h,054h,0ffh	; 91c2  .IUT..*....@.UT.
	defb 02bh,055h,080h,000h,000h,000h,0abh,0ceh,04eh,099h,055h,054h,0ffh,0ffh,0ffh,0ffh	; 91d2  +U......N.UT....
	defb 0ffh,02ah,0aah,092h,0ffh,0ffh,049h,055h,027h,027h,0c8h,097h,0deh,0aah,092h,0ffh	; 91e2  .*....IU''......
	defb 04bh,029h,055h,055h,055h,052h,0abh,0d1h,050h,0a5h,052h,092h,0ffh,0ffh,0ffh,0ffh	; 91f2  K)UUUR..P.R.....
	defb 0ffh,049h,055h,054h,0ffh,0ffh,02ah,055h,024h,021h,014h,0d1h,010h,095h,054h,0ffh	; 9202  .IUT..*U$!....T.
	defb 02bh,055h,0aah,0aah,0aah,0a8h,0abh,0d5h,057h,0bdh,059h,054h,000h,000h,000h,000h	; 9212  +U......W.YT....
	defb 000h,02ah,0aah,092h,000h,000h,049h,055h,027h,02dh,05ch,0b5h,05dh,0aah,092h,000h	; 9222  .*....IU'-\.]...
	defb 04bh,029h,040h,000h,000h,002h,0a8h,051h,050h,0a5h,040h,090h,000h,000h,000h,000h	; 9232  K)@....QP.@.....
	defb 000h,009h,055h,054h,000h,000h,02ah,08ah,021h,02dh,054h,095h,050h,095h,054h,000h	; 9242  ..UT..*.!-T.P.T.
	defb 02bh,055h,0bfh,0ffh,0ffh,0f4h,0afh,04eh,04eh,0a5h,07ah,050h,000h,000h,000h,000h	; 9252  +U.....NN.zP....
	defb 000h,00ah,0aah,090h,000h,000h,009h,024h,0a7h,02dh,054h,095h,05eh,0aah,090h,000h	; 9262  .......$.-T.^...
	defb 00bh,029h,020h,000h,000h,002h,0a0h,060h,0e0h,081h,003h,010h,000h,000h,000h,000h	; 9272  .) ....`........
	defb 000h,008h,000h,010h,000h,000h,008h,031h,080h,00ch,040h,004h,040h,080h,010h,000h	; 9282  .......1..@.@...
	defb 00bh,055h,020h,000h,000h,084h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9292  .U .............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92a2  ................
	defb 0ffh,029h,0c0h,000h,000h,088h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92b2  .)..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92c2  ................
	defb 000h,015h,000h,000h,000h,087h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92e2  ................
	defb 0ffh,0e1h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92f2  .....@..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9302  ................
	defb 000h,002h,051h,051h,051h,051h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 9312  ..QQQQqqqqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 9322  qqqqqqqqqqqqqqqq
	defb 071h,051h,051h,051h,051h,051h,071h,0f0h,0f0h,0f0h,071h,071h,071h,071h,071h,071h	; 9332  qQQQQQq...qqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,0f0h,0f0h,0f0h,071h,071h,071h,071h	; 9342  qqqqqqqqq...qqqq
	defb 071h,051h,051h,051h,051h,051h,071h,071h,071h,071h,071h,071h,0f0h,0f0h,0f8h,0f0h	; 9352  qQQQQQqqqqqq....
	defb 0f0h,071h,071h,071h,0f0h,0f0h,071h,071h,071h,071h,071h,071h,071h,071h,071h,0f0h	; 9362  .qqq..qqqqqqqqq.
	defb 071h,051h,051h,051h,051h,051h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 9372  qQQQQQqqqqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; 9382  qqqqqqqqqqqqqqqq
	defb 071h,051h	; 9392

; ----------------------------------------------------------------------
; DATOS tabla_del_reves: Cada byte, del reves; se copia a 0x9F00
;   0x9394..0x9494  (256 bytes)
DATA_tabla_del_reves:
	defb 000h,008h,004h,00ch,002h,00ah,006h,00eh,001h,009h,005h,00dh,003h,00bh,007h,00fh	; 9394  ................
	defb 080h,088h,084h,08ch,082h,08ah,086h,08eh,081h,089h,085h,08dh,083h,08bh,087h,08fh	; 93a4  ................
	defb 040h,048h,044h,04ch,042h,04ah,046h,04eh,041h,049h,045h,04dh,043h,04bh,047h,04fh	; 93b4  @HDLBJFNAIEMCKGO
	defb 0c0h,0c8h,0c4h,0cch,0c2h,0cah,0c6h,0ceh,0c1h,0c9h,0c5h,0cdh,0c3h,0cbh,0c7h,0cfh	; 93c4  ................
	defb 020h,028h,024h,02ch,022h,02ah,026h,02eh,021h,029h,025h,02dh,023h,02bh,027h,02fh	; 93d4   ($,"*&.!)%-#+'/
	defb 0a0h,0a8h,0a4h,0ach,0a2h,0aah,0a6h,0aeh,0a1h,0a9h,0a5h,0adh,0a3h,0abh,0a7h,0afh	; 93e4  ................
	defb 060h,068h,064h,06ch,062h,06ah,066h,06eh,061h,069h,065h,06dh,063h,06bh,067h,06fh	; 93f4  `hdlbjfnaiemckgo
	defb 0e0h,0e8h,0e4h,0ech,0e2h,0eah,0e6h,0eeh,0e1h,0e9h,0e5h,0edh,0e3h,0ebh,0e7h,0efh	; 9404  ................
	defb 010h,018h,014h,01ch,012h,01ah,016h,01eh,011h,019h,015h,01dh,013h,01bh,017h,01fh	; 9414  ................
	defb 090h,098h,094h,09ch,092h,09ah,096h,09eh,091h,099h,095h,09dh,093h,09bh,097h,09fh	; 9424  ................
	defb 050h,058h,054h,05ch,052h,05ah,056h,05eh,051h,059h,055h,05dh,053h,05bh,057h,05fh	; 9434  PXT\RZV^QYU]S[W_
	defb 0d0h,0d8h,0d4h,0dch,0d2h,0dah,0d6h,0deh,0d1h,0d9h,0d5h,0ddh,0d3h,0dbh,0d7h,0dfh	; 9444  ................
	defb 030h,038h,034h,03ch,032h,03ah,036h,03eh,031h,039h,035h,03dh,033h,03bh,037h,03fh	; 9454  084<2:6>195=3;7?
	defb 0b0h,0b8h,0b4h,0bch,0b2h,0bah,0b6h,0beh,0b1h,0b9h,0b5h,0bdh,0b3h,0bbh,0b7h,0bfh	; 9464  ................
	defb 070h,078h,074h,07ch,072h,07ah,076h,07eh,071h,079h,075h,07dh,073h,07bh,077h,07fh	; 9474  pxt|rzv~qyu}s{w.
	defb 0f0h,0f8h,0f4h,0fch,0f2h,0fah,0f6h,0feh,0f1h,0f9h,0f5h,0fdh,0f3h,0fbh,0f7h,0ffh	; 9484  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_musica: Las catorce rutinas
;   0x9494..0x94b0  (28 bytes)
DATA_ordenes_de_musica:
	defb 07bh,098h,063h,097h,057h,098h,03dh,098h,060h,098h,073h,097h,0f1h,096h,07eh,097h	; 9494  {.c.W.=.`.s...~.
	defb 090h,097h,0a2h,097h,0c3h,097h,002h,098h,00fh,098h,0aeh,097h	; 94a4  ............

; ----------------------------------------------------------------------
; DATOS sin_envolvente: Una envolvente vacia
;   0x94b0..0x94b1  (1 bytes)
DATA_sin_envolvente:
	defb 080h	; 94b0

; ======================================================================
; CODIGO 0x94b1..0x9885  (980 bytes)
; ======================================================================


pon_musica:		; HL, DE y BC, las tres partituras
	di			;94b1   ; sin interrupciones mientras: el canal A de la musica
	push hl			;94b2   ; guarda HL: el bucle lo gasta
	push de			;94b3   ; guarda DE: el bucle lo gasta
	push bc			;94b4   ; guarda BC: el bucle lo gasta
	ld hl,098b7h		;94b5   ; el canal A de la musica
	ld (hl),000h		;94b8   ; 0, en el canal A de la musica
	ld de,098b8h		;94ba   ; el canal A, desde el segundo byte
	ld bc,0004ah		;94bd   ; 74 bytes
	ldir		;94c0   ; copia el canal A de la musica en: el canal A, desde el segundo byte
	ld a,038h		;94c2   ; en que canal: 0x38
	ld (0993eh),a		;94c4   ; guarda la mezcla del PSG
	pop bc			;94c7   ; BC otra vez, como en 0x94B4
	pop de			;94c8   ; DE otra vez: la partitura HL en el canal A
	pop hl			;94c9   ; HL otra vez: la partitura HL en el canal A
	xor a			;94ca   ; A a cero, para la partitura HL en el canal A
	push af			;94cb   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;94cc   ; la partitura HL en el canal A
	pop af			;94cf   ; A y banderas otra vez, como en 0x94CB
	push bc			;94d0   ; BC pasa a BC
	pop bc			;94d1   ; y ya esta en BC
	push de			;94d2   ; DE pasa a HL
	pop hl			;94d3   ; y ya esta en HL
	ld a,001h		;94d4   ; en que canal: 1
	push af			;94d6   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;94d7   ; la partitura HL en el canal A
	pop af			;94da   ; A y banderas otra vez, como en 0x94D6
	push bc			;94db   ; BC pasa a HL
	pop hl			;94dc   ; y ya esta en HL
	ld a,002h		;94dd   ; en que canal: 2
	push af			;94df   ; guarda A y banderas mientras llama a pon_canal
	call pon_canal		;94e0   ; la partitura HL en el canal A
	pop af			;94e3   ; A y banderas otra vez, como en 0x94DF
	ei			;94e4   ; vuelven las interrupciones, y con ellas la musica
	ret			;94e5   ; fin de pon_musica
pon_efecto_libre:		; En el primer canal callado
	xor a			;94e6   ; A a cero, para Z si el canal A calla
	call esta_libre		;94e7   ; Z si el canal A calla
	jp z,pon_canal		;94ea   ; si: la partitura HL en el canal A
	inc a			;94ed
	call esta_libre		;94ee   ; Z si el canal A calla
	jp z,pon_canal		;94f1   ; si: la partitura HL en el canal A
	inc a			;94f4
	call esta_libre		;94f5   ; Z si el canal A calla
	jp z,pon_canal		;94f8   ; si: la partitura HL en el canal A
	ret			;94fb   ; fin de pon_efecto_libre
esta_libre:		; Z si el canal A calla
	ld c,a			;94fc
	or a			;94fd   ; A es cero?
	jr z,mira_canal_a		;94fe   ; si: el canal A
	dec a			;9500
	jr z,mira_canal_b		;9501   ; si: el canal B
	ld a,(098e9h)		;9503   ; el canal C de la musica
	bit 7,a		;9506   ; bit 7 del canal C de la musica?
	ld a,c			;9508
	ret			;9509   ; fin de esta_libre
mira_canal_b:		; El canal B
	ld a,(098d0h)		;950a   ; el canal B de la musica
	bit 7,a		;950d   ; bit 7 del canal B de la musica?
	ld a,c			;950f
	ret			;9510   ; fin de mira_canal_b
mira_canal_a:		; El canal A
	ld a,(098b7h)		;9511   ; el canal A de la musica
	bit 7,a		;9514   ; bit 7 del canal A de la musica?
	ld a,c			;9516
	ret			;9517   ; fin de mira_canal_a
pon_canal:		; La partitura HL en el canal A
	push af			;9518   ; guarda A y banderas: hace falta para otra cosa (el canal A de la musica)
	push ix		;9519   ; guarda IX: hace falta para otra cosa (el canal A de la musica)
	push de			;951b   ; guarda DE: hace falta para otra cosa (el canal A de la musica)
	or a			;951c   ; A es cero?
	jr nz,pon_canal_1		;951d   ; no: adelante, a 0x9528: el canal B de la musica
	ld ix,098b7h		;951f   ; el canal A de la musica
	ld de,09902h		;9523   ; la pila del canal A
	jr pon_canal_3		;9526   ; adelante, a 0x953B: la partitura
pon_canal_1:
	dec a			;9528
	jr nz,pon_canal_2		;9529   ; no: adelante, a 0x9534: el canal C de la musica
	ld ix,098d0h		;952b   ; el canal B de la musica
	ld de,09916h		;952f   ; la pila del canal B
	jr pon_canal_3		;9532   ; adelante, a 0x953B: la partitura
pon_canal_2:
	ld ix,098e9h		;9534   ; el canal C de la musica
	ld de,0992ah		;9538   ; la pila del canal C
pon_canal_3:
	ld (ix+010h),l		;953b   ; guarda la partitura
	ld (ix+011h),h		;953e   ; guarda la partitura, byte alto
	ld hl,094b0h		;9541   ; una envolvente vacia
	ld (ix+004h),l		;9544   ; guarda envolvente de volumen
	ld (ix+005h),h		;9547   ; guarda envolvente de volumen, byte alto
	ld (ix+00ah),l		;954a   ; guarda envolvente de tono
	ld (ix+00bh),h		;954d   ; guarda envolvente de tono, byte alto
	ld (ix+012h),e		;9550   ; guarda su pila
	ld (ix+016h),e		;9553   ; guarda fondo de su pila
	ld (ix+013h),d		;9556   ; guarda su pila, byte alto
	ld (ix+017h),d		;9559   ; guarda fondo de su pila, byte alto
	xor a			;955c   ; A a cero, para marcas del canal
	set 7,a		;955d   ; pone el bit 7 de A
	ld (ix+000h),a		;955f   ; guarda marcas del canal
	xor a			;9562   ; A a cero, para cuadros de esta nota
	ld (ix+003h),a		;9563   ; guarda cuadros de esta nota
	pop de			;9566   ; DE otra vez, como en 0x951B
	pop ix		;9567   ; IX otra vez, como en 0x9519
	pop af			;9569   ; A y banderas otra vez, como en 0x9518
	ret			;956a   ; fin de pon_canal
toca:		; Un cuadro de musica: los tres canales, y al PSG
	push ix		;956b   ; guarda IX mientras llama a lleva_canal y al_psg
	ld ix,098b7h		;956d   ; el canal A de la musica
	ld a,001h		;9571
	call lleva_canal		;9573   ; un canal
	ld ix,098d0h		;9576   ; el canal B de la musica
	ld a,002h		;957a
	call lleva_canal		;957c   ; un canal
	ld ix,098e9h		;957f   ; el canal C de la musica
	ld a,003h		;9583
	call lleva_canal		;9585   ; un canal
	call al_psg		;9588   ; tono, volumen y ruido, a los registros
	pop ix		;958b   ; IX otra vez, como en 0x956B
	ret			;958d   ; fin de toca
al_psg:		; Tono, volumen y ruido, a los registros
	ld ix,098b7h		;958e   ; el canal A de la musica
	bit 6,(ix+000h)		;9592   ; mira el bit 6: marcas del canal
	jr nz,al_psg_1		;9596   ; no: adelante, a 0x95B0: el canal B de la musica
	ld a,00ah		;9598   ; registro del PSG: 0x0A
	ld c,(ix+014h)		;959a   ; volumen
	call al_registro		;959d   ; C al registro A del PSG
	ld a,004h		;95a0   ; registro del PSG: 4
	ld c,(ix+001h)		;95a2   ; periodo
	call al_registro		;95a5   ; C al registro A del PSG
	ld a,005h		;95a8   ; registro del PSG: 5
	ld c,(ix+002h)		;95aa   ; periodo, byte alto
	call al_registro		;95ad   ; C al registro A del PSG
al_psg_1:
	ld ix,098d0h		;95b0   ; el canal B de la musica
	bit 6,(ix+000h)		;95b4   ; mira el bit 6: marcas del canal
	jr nz,al_psg_2		;95b8   ; no: adelante, a 0x95D2: el canal C de la musica
	ld a,009h		;95ba   ; registro del PSG: 9
	ld c,(ix+014h)		;95bc   ; volumen
	call al_registro		;95bf   ; C al registro A del PSG
	ld a,002h		;95c2   ; registro del PSG: 2
	ld c,(ix+001h)		;95c4   ; periodo
	call al_registro		;95c7   ; C al registro A del PSG
	ld a,003h		;95ca   ; registro del PSG: 3
	ld c,(ix+002h)		;95cc   ; periodo, byte alto
	call al_registro		;95cf   ; C al registro A del PSG
al_psg_2:
	ld ix,098e9h		;95d2   ; el canal C de la musica
	bit 6,(ix+000h)		;95d6   ; mira el bit 6: marcas del canal
	jr nz,al_psg_3		;95da   ; no: adelante, a 0x95F4: la mezcla del PSG
	ld a,008h		;95dc   ; registro del PSG: 8
	ld c,(ix+014h)		;95de   ; volumen
	call al_registro		;95e1   ; C al registro A del PSG
	ld a,000h		;95e4   ; registro del PSG: 0
	ld c,(ix+001h)		;95e6   ; periodo
	call al_registro		;95e9   ; C al registro A del PSG
	ld a,001h		;95ec   ; registro del PSG: 1
	ld c,(ix+002h)		;95ee   ; periodo, byte alto
	call al_registro		;95f1   ; C al registro A del PSG
al_psg_3:
	ld a,(0993eh)		;95f4   ; la mezcla del PSG
	ld c,a			;95f7   ; la mezcla del PSG, a C
	ld a,007h		;95f8   ; registro del PSG: 7
	call al_registro		;95fa   ; C al registro A del PSG
	ld a,(0993fh)		;95fd   ; periodo del ruido, si ha cambiado
	bit 7,a		;9600   ; bit 7 de periodo del ruido, si ha cambiado?
	ret z			;9602   ; sale de al_psg si es cero: periodo del ruido, si ha cambiado
	res 7,a		;9603   ; quita el bit 7 de periodo del ruido, si ha cambiado
	ld (0993fh),a		;9605   ; guarda periodo del ruido, si ha cambiado
	ld c,a			;9608   ; periodo del ruido, si ha cambiado, a C
	ld a,006h		;9609   ; registro del PSG: 6
	jp al_registro		;960b   ; C al registro A del PSG
lleva_canal:		; Un canal: la nota que suena, o la orden siguiente
	bit 7,(ix+000h)		;960e   ; mira el bit 7: marcas del canal
	jr nz,lleva_canal_1		;9612   ; no: adelante, a 0x9619: que canal se esta llevando
	set 6,(ix+000h)		;9614   ; pone el bit 6: marcas del canal
	ret			;9618   ; fin de lleva_canal
lleva_canal_1:
	ld (09940h),a		;9619   ; guarda que canal se esta llevando
	ld a,(ix+003h)		;961c   ; cuadros de esta nota
	or a			;961f   ; cuadros de esta nota: es cero?
	jr z,lleva_canal_2		;9620   ; si: adelante, a 0x962B: mira el bit 0: marcas del canal
	dec (ix+003h)		;9622   ; cuadros de esta nota, uno menos
	call mueve_volumen		;9625   ; un paso de la envolvente de volumen
	jp mueve_volumen_5		;9628   ; adelante, a 0x9685: mira el bit 2: marcas del canal
lleva_canal_2:
	bit 0,(ix+000h)		;962b   ; mira el bit 0: marcas del canal
	jr nz,lleva_canal_3		;962f   ; no: adelante, a 0x9636: quita el bit 0: marcas del canal
	call lee_partitura		;9631   ; la orden o la nota siguiente
	jr lleva_canal_2		;9634   ; atras, a 0x962B: mira el bit 0: marcas del canal
lleva_canal_3:
	res 0,(ix+000h)		;9636   ; quita el bit 0: marcas del canal
	ret			;963a   ; fin de lleva_canal
mueve_volumen:		; Un paso de la envolvente de volumen
	bit 1,(ix+000h)		;963b   ; mira el bit 1: marcas del canal
	ret nz			;963f   ; sale de mueve_volumen si no es cero: mira el bit 1: marcas del canal
	ld a,(ix+008h)		;9640   ; cuadros hasta el paso de volumen
	or a			;9643   ; cuadros hasta el paso de volumen: es cero?
	jr z,mueve_volumen_1		;9644   ; si: adelante, a 0x964A: cada cuantos cuadros, el volumen
	dec (ix+008h)		;9646   ; cuadros hasta el paso de volumen, uno menos
	ret			;9649   ; fin de mueve_volumen
mueve_volumen_1:
	ld a,(ix+009h)		;964a   ; cada cuantos cuadros, el volumen
	ld (ix+008h),a		;964d   ; guarda cuadros hasta el paso de volumen
	ld l,(ix+006h)		;9650   ; por donde va la de volumen
	ld h,(ix+007h)		;9653   ; por donde va, byte alto
	ld a,080h		;9656
	cp (hl)			;9658
	jr nz,mueve_volumen_2		;9659   ; no: adelante, a 0x9665: pone el bit 1: marcas del canal
	ld l,(ix+004h)		;965b   ; envolvente de volumen
	ld h,(ix+005h)		;965e   ; envolvente de volumen, byte alto
	cp (hl)			;9661
	ret z			;9662   ; sale de mueve_volumen si es igual
	jr mueve_volumen_3		;9663   ; adelante, a 0x966F: por donde va la de volumen
mueve_volumen_2:
	ld a,081h		;9665
	cp (hl)			;9667
	jr nz,mueve_volumen_3		;9668   ; no: adelante, a 0x966F: por donde va la de volumen
	set 1,(ix+000h)		;966a   ; pone el bit 1: marcas del canal
	ret			;966e   ; fin de mueve_volumen
mueve_volumen_3:
	ld c,(hl)			;966f
	inc hl			;9670   ; HL al byte siguiente, para la proxima
	ld (ix+006h),l		;9671   ; guarda por donde va la de volumen
	ld (ix+007h),h		;9674   ; guarda por donde va, byte alto
	ld a,(ix+014h)		;9677   ; volumen
	add a,c			;967a   ; volumen + C
	ld c,a			;967b
	bit 7,a		;967c   ; bit 7 de A?
	jr z,mueve_volumen_4		;967e   ; no: adelante, a 0x9681: volumen
	xor a			;9680   ; A a cero, para volumen
mueve_volumen_4:
	ld (ix+014h),a		;9681   ; guarda volumen
	ret			;9684   ; fin de mueve_volumen
mueve_volumen_5:
	bit 2,(ix+000h)		;9685   ; mira el bit 2: marcas del canal
	ret nz			;9689   ; sale de mueve_volumen si no es cero: mira el bit 2: marcas del canal
	ld a,(ix+00eh)		;968a   ; cuadros hasta el paso de tono
	or a			;968d   ; cuadros hasta el paso de tono: es cero?
	jr z,mueve_volumen_6		;968e   ; si: adelante, a 0x9694: cada cuantos cuadros, el tono
	dec (ix+00eh)		;9690   ; cuadros hasta el paso de tono, uno menos
	ret			;9693   ; fin de mueve_volumen
mueve_volumen_6:
	ld a,(ix+00fh)		;9694   ; cada cuantos cuadros, el tono
	ld (ix+00eh),a		;9697   ; guarda cuadros hasta el paso de tono
	ld l,(ix+00ch)		;969a   ; por donde va la de tono
	ld h,(ix+00dh)		;969d   ; por donde va, byte alto
	ld a,080h		;96a0
	cp (hl)			;96a2
	jr nz,mueve_volumen_7		;96a3   ; no: adelante, a 0x96AF: pone el bit 2: marcas del canal
	ld l,(ix+00ah)		;96a5   ; envolvente de tono
	ld h,(ix+00bh)		;96a8   ; envolvente de tono, byte alto
	cp (hl)			;96ab
	ret z			;96ac   ; sale de mueve_volumen si es igual
	jr mueve_volumen_8		;96ad   ; adelante, a 0x96B9: por donde va la de tono
mueve_volumen_7:
	ld a,081h		;96af
	cp (hl)			;96b1
	jr nz,mueve_volumen_8		;96b2   ; no: adelante, a 0x96B9: por donde va la de tono
	set 2,(ix+000h)		;96b4   ; pone el bit 2: marcas del canal
	ret			;96b8   ; fin de mueve_volumen
mueve_volumen_8:
	ld c,(hl)			;96b9
	inc hl			;96ba   ; HL al byte siguiente, para la proxima
	ld (ix+00ch),l		;96bb   ; guarda por donde va la de tono
	ld (ix+00dh),h		;96be   ; guarda por donde va, byte alto
	ld l,(ix+001h)		;96c1   ; periodo
	ld h,(ix+002h)		;96c4   ; periodo, byte alto
	ld b,000h		;96c7   ; 0 vueltas
	bit 7,c		;96c9   ; bit 7 de C?
	jr z,mueve_volumen_9		;96cb   ; no: adelante, a 0x96CE: periodo
	dec b			;96cd   ; 0 vueltas - 1
mueve_volumen_9:
	add hl,bc			;96ce   ; HL + BC
	ld (ix+001h),l		;96cf   ; guarda periodo
	ld (ix+002h),h		;96d2   ; guarda periodo, byte alto
	ret			;96d5   ; fin de mueve_volumen
lee_partitura:		; La orden o la nota siguiente
	ld l,(ix+010h)		;96d6   ; la partitura
	ld h,(ix+011h)		;96d9   ; la partitura, byte alto
	ld a,(hl)			;96dc   ; lee el byte que toca
	cp 060h		;96dd   ; 0x60?
	jr c,nota		;96df   ; si: su periodo, bajando octavas desde la tabla
	sub 060h		;96e1   ; A - 0x60
	add a,a			;96e3   ; por 2: cada orden es una direccion
	push hl			;96e4   ; guarda HL: hace falta para otra cosa (las rutinas de las ordenes de musica)
	ld e,a			;96e5
	ld d,000h		;96e6   ; D a cero: solo cuenta E
	ld hl,09494h		;96e8   ; las rutinas de las ordenes de musica
	add hl,de			;96eb   ; las rutinas de las ordenes de musica + DE
	ld e,(hl)			;96ec   ; E, byte bajo de las rutinas de las ordenes de musica
	inc hl			;96ed   ; HL al byte siguiente de las rutinas de las ordenes de musica
	ld d,(hl)			;96ee   ; D, byte alto de las rutinas de las ordenes de musica
	ex de,hl			;96ef   ; HL pasa a DE: las rutinas de las ordenes de musica
	jp (hl)			;96f0   ; salta a donde diga HL
orden_silencio:		; Un silencio de C cuadros
	pop hl			;96f1   ; HL otra vez: cuadros de esta nota
	inc hl			;96f2   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;96f3
	dec c			;96f4
	ld (ix+003h),c		;96f5   ; guarda cuadros de esta nota
	ld de,00000h		;96f8
	push hl			;96fb   ; guarda HL: se saca mas adelante, en otra parte
	jr empieza_la_nota		;96fc   ; con sus envolventes desde el principio
nota:		; Su periodo, bajando octavas desde la tabla
	inc hl			;96fe   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;96ff
	dec c			;9700
	ld (ix+003h),c		;9701   ; guarda cuadros de esta nota
	push hl			;9704   ; guarda HL: se saca mas adelante, en otra parte
	ld hl,098aeh		;9705   ; donde empieza cada octava
	ld b,0ffh		;9708   ; 255 vueltas
nota_1:
	cp (hl)			;970a   ; A, contra donde empieza cada octava
	jr c,nota_2		;970b   ; si: adelante, a 0x9711
	inc b			;970d   ; 255 vueltas + 1
	inc hl			;970e   ; HL al byte siguiente de donde empieza cada octava
	jr nota_1		;970f   ; atras, a 0x970A
nota_2:
	dec hl			;9711   ; HL, al byte de antes de donde empieza cada octava
	sub (hl)			;9712   ; A - donde empieza cada octava
	ld l,a			;9713
	ld h,000h		;9714   ; H a cero, para multiplicar solo L
	add hl,hl			;9716   ; HL x 2, y ya esta
	ld de,09885h		;9717   ; los periodos de las notas
	add hl,de			;971a   ; HL + los periodos de las notas
	ld e,(hl)			;971b   ; E, byte bajo de la direccion leida
	inc hl			;971c   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;971d   ; D, byte alto de la direccion leida
	inc b			;971e   ; 255 vueltas + 1
	jr nota_4		;971f   ; adelante, a 0x9725: marcas del canal:
nota_3:
	srl d		;9721   ; D: entre 2
	rr e		;9723   ; E: a la derecha, con el acarreo
nota_4:
	djnz nota_3		;9725   ; repite desde 0x9721, B vueltas: marcas del canal:
empieza_la_nota:		; Con sus envolventes desde el principio
	ld (ix+000h),081h		;9727   ; marcas del canal: 0x81
	ld (ix+001h),e		;972b   ; guarda periodo
	ld (ix+002h),d		;972e   ; guarda periodo, byte alto
	ld a,(ix+015h)		;9731   ; volumen de cada nota
	bit 7,a		;9734   ; bit 7 de volumen de cada nota?
	jr z,empieza_la_nota_1		;9736   ; no: adelante, a 0x9739: volumen
	xor a			;9738   ; A a cero, para volumen
empieza_la_nota_1:
	ld (ix+014h),a		;9739   ; guarda volumen
	ld e,(ix+004h)		;973c   ; envolvente de volumen
	ld d,(ix+005h)		;973f   ; envolvente de volumen, byte alto
	ld (ix+006h),e		;9742   ; guarda por donde va la de volumen
	ld (ix+007h),d		;9745   ; guarda por donde va, byte alto
	ld a,(ix+009h)		;9748   ; cada cuantos cuadros, el volumen
	ld (ix+008h),a		;974b   ; guarda cuadros hasta el paso de volumen
	ld e,(ix+00ah)		;974e   ; envolvente de tono
	ld d,(ix+00bh)		;9751   ; envolvente de tono, byte alto
	ld (ix+00ch),e		;9754   ; guarda por donde va la de tono
	ld (ix+00dh),d		;9757   ; guarda por donde va, byte alto
	ld a,(ix+00fh)		;975a   ; cada cuantos cuadros, el tono
	ld (ix+00eh),a		;975d   ; guarda cuadros hasta el paso de tono
	jp sigue_tras_orden		;9760   ; guarda por donde va la partitura
orden_llama:		; Toca un trozo aparte, y vuelve
	pop hl			;9763   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;9764   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9765   ; E, byte bajo de la direccion leida
	inc hl			;9766   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;9767   ; D, byte alto: la partitura
	inc hl			;9768   ; HL al byte siguiente, para la proxima
	ex de,hl			;9769   ; HL pasa a DE, y al reves
	ld (ix+010h),l		;976a   ; guarda la partitura
	ld (ix+011h),h		;976d   ; guarda la partitura, byte alto
	jp nota_a_periodo		;9770   ; el periodo de la nota
orden_ruido:		; El periodo del ruido
	pop hl			;9773   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;9774   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9775   ; lee el byte que toca
	or 080h		;9776   ; A, con los bits de 0x80 puestos
	ld (0993fh),a		;9778   ; guarda periodo del ruido, si ha cambiado
sigue_1:		; A la orden siguiente
	jp sigue_tras_orden_1		;977b   ; adelante, a 0x97E9: la partitura
orden_volumen:		; La envolvente de volumen, y su paso
	pop hl			;977e   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;977f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9780   ; lee el byte que toca: cada cuantos cuadros, el volumen
	ld (ix+009h),a		;9781   ; guarda cada cuantos cuadros, el volumen
	inc hl			;9784   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9785   ; E, byte bajo: envolvente de volumen
	inc hl			;9786   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;9787   ; D, byte alto: envolvente de volumen
	ld (ix+004h),e		;9788   ; guarda envolvente de volumen
	ld (ix+005h),d		;978b   ; guarda envolvente de volumen, byte alto
	jr sigue_1		;978e   ; A la orden siguiente
orden_tono:		; La envolvente de tono, y su paso
	pop hl			;9790   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;9791   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9792   ; lee el byte que toca: cada cuantos cuadros, el tono
	ld (ix+00fh),a		;9793   ; guarda cada cuantos cuadros, el tono
	inc hl			;9796   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9797   ; E, byte bajo: envolvente de tono
	inc hl			;9798   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;9799   ; D, byte alto: envolvente de tono
	ld (ix+00ah),e		;979a   ; guarda envolvente de tono
	ld (ix+00bh),d		;979d   ; guarda envolvente de tono, byte alto
	jr sigue_tras_orden_1		;97a0   ; adelante, a 0x97E9: la partitura
orden_salta:		; La partitura sigue en otro sitio
	pop hl			;97a2   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;97a3   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;97a4   ; E, byte bajo: la partitura
	inc hl			;97a5   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;97a6   ; D, byte alto: la partitura
	ld (ix+010h),e		;97a7   ; guarda la partitura
	ld (ix+011h),d		;97aa   ; guarda la partitura, byte alto
	ret			;97ad   ; fin de orden_salta
orden_sale:		; Sale de la repeticion en la ultima vuelta
	call saca_cuenta		;97ae   ; saca B de la pila del canal
	call guarda_vuelta		;97b1   ; guarda DE en la pila del canal
	dec b			;97b4
	jr z,orden_salta		;97b5   ; si: la partitura sigue en otro sitio
	inc b			;97b7
	call nota_a_periodo		;97b8   ; el periodo de la nota
	call guarda_cuenta		;97bb   ; guarda B en la pila del canal
	pop hl			;97be   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;97bf   ; HL al byte siguiente, para la proxima
	inc hl			;97c0   ; HL al byte siguiente, para la proxima
	jr sigue_tras_orden_1		;97c1   ; adelante, a 0x97E9: la partitura
orden_vuelve:		; Vuelve de un trozo; sin trozo, se acaba
	pop hl			;97c3   ; saca HL, que se guardo antes de llegar aqui
	ld l,(ix+012h)		;97c4   ; su pila
	ld h,(ix+013h)		;97c7   ; su pila, byte alto
	ld e,(ix+016h)		;97ca   ; fondo de su pila
	ld d,(ix+017h)		;97cd   ; fondo de su pila, byte alto
	or a			;97d0   ; sin acarreo, para restar bien
	sbc hl,de		;97d1   ; HL - DE
	jr z,se_acaba		;97d3   ; si: calla el canal
	call guarda_vuelta		;97d5   ; guarda DE en la pila del canal
	ld (ix+010h),e		;97d8   ; guarda la partitura
	ld (ix+011h),d		;97db   ; guarda la partitura, byte alto
	ret			;97de   ; fin de orden_vuelve
se_acaba:		; Calla el canal
	ld (ix+000h),001h		;97df   ; marcas del canal: 1
	ld (ix+014h),000h		;97e3   ; volumen, a cero
	ret			;97e7   ; fin de se_acaba
sigue_tras_orden:		; Guarda por donde va la partitura
	pop hl			;97e8   ; saca HL, que se guardo antes de llegar aqui
sigue_tras_orden_1:
	inc hl			;97e9   ; HL al byte siguiente, para la proxima
	ld (ix+010h),l		;97ea   ; guarda la partitura
	ld (ix+011h),h		;97ed   ; guarda la partitura, byte alto
	ret			;97f0   ; fin de sigue_tras_orden
guarda_vuelta:		; Guarda DE en la pila del canal
	ld l,(ix+012h)		;97f1   ; su pila
	ld h,(ix+013h)		;97f4   ; su pila, byte alto
	dec hl			;97f7   ; HL, al byte de antes
	ld d,(hl)			;97f8
	dec hl			;97f9   ; HL, al byte de antes
	ld e,(hl)			;97fa
	ld (ix+012h),l		;97fb   ; guarda su pila
	ld (ix+013h),h		;97fe   ; guarda su pila, byte alto
	ret			;9801   ; fin de guarda_vuelta
orden_repite:		; Empieza una repeticion de B vueltas
	pop hl			;9802   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;9803   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;9804
	ex de,hl			;9805   ; HL pasa a DE, y al reves
	call nota_a_periodo		;9806   ; el periodo de la nota
	call guarda_cuenta		;9809   ; guarda B en la pila del canal
	ex de,hl			;980c   ; HL pasa a DE: B en la pila del canal
sigue_2:		; A la orden siguiente
	jr sigue_tras_orden_1		;980d   ; atras, a 0x97E9: la partitura
orden_otra_vez:		; Otra vuelta de la repeticion
	call saca_cuenta		;980f   ; saca B de la pila del canal
	call guarda_vuelta		;9812   ; guarda DE en la pila del canal
	dec b			;9815
	jr z,sigue_tras_orden		;9816   ; si: guarda por donde va la partitura
	pop hl			;9818   ; saca HL, que se guardo antes de llegar aqui
	ld l,e			;9819
	ld h,d			;981a
	push hl			;981b   ; guarda HL: se saca mas adelante, en otra parte
	call nota_a_periodo		;981c   ; el periodo de la nota
	call guarda_cuenta		;981f   ; guarda B en la pila del canal
	jr sigue_tras_orden		;9822   ; guarda por donde va la partitura
guarda_cuenta:		; Guarda B en la pila del canal
	ld l,(ix+012h)		;9824   ; su pila
	ld h,(ix+013h)		;9827   ; su pila, byte alto
	ld (hl),b			;982a
	inc hl			;982b   ; HL al byte siguiente, para la proxima
	jr guarda_la_pila		;982c   ; por donde va la pila
saca_cuenta:		; Saca B de la pila del canal
	ld l,(ix+012h)		;982e   ; su pila
	ld h,(ix+013h)		;9831   ; su pila, byte alto
	dec hl			;9834   ; HL, al byte de antes
	ld b,(hl)			;9835
guarda_la_pila:		; Por donde va la pila
	ld (ix+012h),l		;9836   ; guarda su pila
	ld (ix+013h),h		;9839   ; guarda su pila, byte alto
	ret			;983c   ; fin de guarda_la_pila
orden_con_ruido:		; Ruido en el canal
	ld hl,0993eh		;983d   ; la mezcla del PSG
	ld a,(09940h)		;9840   ; que canal se esta llevando
	cp 003h		;9843   ; que canal se esta llevando: 3?
	jr nz,orden_con_ruido_1		;9845   ; no: adelante, a 0x984B
	res 3,(hl)		;9847   ; quita el bit 3 de la mezcla del PSG
	jr sigue_tras_orden		;9849   ; guarda por donde va la partitura
orden_con_ruido_1:
	cp 002h		;984b   ; que canal se esta llevando: 2?
	jr nz,orden_con_ruido_2		;984d   ; no: adelante, a 0x9853
	res 4,(hl)		;984f   ; quita el bit 4 de la mezcla del PSG
	jr sigue_tras_orden		;9851   ; guarda por donde va la partitura
orden_con_ruido_2:
	res 5,(hl)		;9853   ; quita el bit 5 de la mezcla del PSG
	jr sigue_tras_orden		;9855   ; guarda por donde va la partitura
orden_volumen_fijo:		; El volumen con que empiezan las notas
	pop hl			;9857   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;9858   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9859   ; lee el byte que toca: volumen de cada nota
	ld (ix+015h),a		;985a   ; guarda volumen de cada nota
	jp sigue_2		;985d   ; A la orden siguiente
orden_sin_ruido:		; Quita el ruido del canal
	ld hl,0993eh		;9860   ; la mezcla del PSG
	ld a,(09940h)		;9863   ; que canal se esta llevando
	cp 003h		;9866   ; que canal se esta llevando: 3?
	jr nz,orden_sin_ruido_2		;9868   ; no: adelante, a 0x986F
	set 3,(hl)		;986a   ; pone el bit 3 de la mezcla del PSG
orden_sin_ruido_1:
	jp sigue_tras_orden		;986c   ; guarda por donde va la partitura
orden_sin_ruido_2:
	cp 002h		;986f   ; que canal se esta llevando: 2?
	jr nz,orden_sin_ruido_3		;9871   ; no: adelante, a 0x9877
	set 4,(hl)		;9873   ; pone el bit 4 de la mezcla del PSG
	jr orden_sin_ruido_1		;9875   ; atras, a 0x986C: por donde va la partitura
orden_sin_ruido_3:
	set 5,(hl)		;9877   ; pone el bit 5 de la mezcla del PSG
	jr orden_sin_ruido_1		;9879   ; atras, a 0x986C: por donde va la partitura
orden_fin:		; Se acaba la partitura
	pop hl			;987b   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),001h		;987c   ; marcas del canal: 1
	ld (ix+014h),000h		;9880   ; volumen, a cero
	ret			;9884   ; fin de orden_fin

; ----------------------------------------------------------------------
; DATOS periodos: Las doce notas de la octava mas grave
;   0x9885..0x989d  (24 bytes)
DATA_periodos:
	defb 0dch,01dh,030h,01ch,09ah,01ah,01ch,019h,0b4h,017h,05eh,016h,01eh,015h,0eeh,013h	; 9885  ..0.......^.....
	defb 0d0h,012h,0c2h,011h,0c2h,010h,0d2h,00fh	; 9895  ........

; ======================================================================
; CODIGO 0x989d..0x98ae  (17 bytes)
; ======================================================================


nota_a_periodo:		; El periodo de la nota
	ld l,(ix+012h)		;989d   ; cuanto por delante se pinta
	ld h,(ix+013h)		;98a0   ; altura
	ld (hl),e			;98a3
	inc hl			;98a4   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;98a5
	inc hl			;98a6   ; HL al byte siguiente, para la proxima
	ld (ix+012h),l		;98a7   ; guarda cuanto por delante se pinta
	ld (ix+013h),h		;98aa   ; guarda altura
	ret			;98ad   ; fin de nota_a_periodo

; ----------------------------------------------------------------------
; DATOS octavas: Donde empieza cada una
;   0x98ae..0x98b7  (9 bytes)
DATA_octavas:
	defb 000h,00ch,018h,024h,030h,03ch,048h,054h,060h	; 98ae  ...$0<HT`

; ----------------------------------------------------------------------
; DATOS canales: Los tres canales y sus pilas
;   0x98b7..0x9941  (138 bytes)
DATA_canales:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98b7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98c7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98d7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98e7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9907  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9917  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9927  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9937  ..........

; ----------------------------------------------------------------------
; DATOS musica_a: La primera voz
;   0x9941..0x9972  (49 bytes)
DATA_musica_a:
	defb 062h,00ah,068h,001h,0d2h,099h,043h,00ch,046h,006h,066h,012h,043h,00ch,041h,006h	; 9941  b.h...C.F.f.C.A.
	defb 03fh,00ch,041h,006h,066h,030h,03fh,006h,041h,012h,043h,012h,046h,012h,043h,00ch	; 9951  ?.A.f0?.A.C.F.C.
	defb 041h,006h,03fh,00ch,041h,006h,066h,01eh,03fh,006h,041h,012h,03fh,012h,069h,041h	; 9961  A.?.A.f.?.A.?.iA
	defb 099h	; 9971

; ----------------------------------------------------------------------
; DATOS musica_b: La segunda voz
;   0x9972..0x999d  (43 bytes)
DATA_musica_b:
	defb 062h,00fh,067h,001h,0ceh,099h,024h,012h,066h,01eh,022h,006h,023h,00ch,024h,018h	; 9972  b.g...$.f.".#.$.
	defb 066h,01eh,01fh,006h,022h,012h,024h,012h,066h,01eh,022h,006h,023h,00ch,027h,012h	; 9982  f...".$.f.".#.'.
	defb 027h,006h,026h,012h,024h,012h,022h,012h,069h,072h,099h	; 9992  '.&.$.".ir.

; ----------------------------------------------------------------------
; DATOS musica_c: La tercera voz
;   0x999d..0x99c9  (44 bytes)
DATA_musica_c:
	defb 062h,00fh,067h,001h,0d0h,099h,06bh,002h,065h,01fh,063h,066h,012h,064h,066h,012h	; 999d  b.g...k.e.cf.df.
	defb 065h,000h,063h,066h,012h,064h,066h,00ch,065h,01fh,063h,066h,012h,066h,012h,066h	; 99ad  e.cf.df.e.cf.f.f
	defb 006h,065h,000h,066h,012h,06dh,0c9h,099h,064h,066h,012h,06ch	; 99bd  .e.f.m..df.l

; ----------------------------------------------------------------------
; DATOS musica_trozos: Las envolventes de las tres voces
;   0x99c9..0x99e5  (28 bytes)
DATA_musica_trozos:
	defb 066h,012h,069h,09dh,099h,0feh,080h,0fbh,080h,000h,000h,000h,000h,002h,0feh,002h	; 99c9  f.i.............
	defb 0feh,002h,0feh,002h,0feh,002h,0feh,002h,0feh,002h,0feh,081h	; 99d9  ............

; ----------------------------------------------------------------------
; DATOS silencio: Nada
;   0x99e5..0x99e7  (2 bytes)
DATA_silencio:
	defb 064h,060h	; 99e5

; ----------------------------------------------------------------------
; DATOS sonido_bote: El balon contra el suelo
;   0x99e7..0x99f9  (18 bytes)
DATA_sonido_bote:
	defb 064h,062h,00fh,068h,001h,0f5h,099h,067h,001h,0f7h,099h,018h,014h,060h,0e7h,080h	; 99e7  db.h...g.....`..
	defb 0ffh,080h	; 99f7

; ----------------------------------------------------------------------
; DATOS sonido_aro: El balon da en el aro
;   0x99f9..0x9a11  (24 bytes)
DATA_sonido_aro:
	defb 062h,00ch,067h,001h,006h,09ah,065h,008h,063h,066h,014h,064h,060h,001h,001h,001h	; 99f9  b.g...e.cf.d`...
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0fdh,081h	; 9a09  ........

; ----------------------------------------------------------------------
; DATOS sonido_canasta: El balon entra
;   0x9a11..0x9a31  (32 bytes)
DATA_sonido_canasta:
	defb 062h,00fh,065h,01eh,063h,066h,001h,065h,019h,066h,001h,065h,014h,066h,001h,065h	; 9a11  b.e.cf.e.f.e.f.e
	defb 00fh,066h,001h,065h,00ah,066h,001h,065h,005h,066h,001h,065h,000h,066h,001h,060h	; 9a21  .f.e.f.e.f.e.f.`

; ----------------------------------------------------------------------
; DATOS sonido_publico: La red, y el principio
;   0x9a31..0x9a5d  (44 bytes)
DATA_sonido_publico:
	defb 062h,00ch,065h,00fh,067h,002h,04ch,09ah,063h,066h,00ah,067h,002h,04eh,09ah,062h	; 9a31  b.e.g.L.cf.g.N.b
	defb 00fh,066h,014h,067h,005h,04fh,09ah,066h,04bh,064h,060h,003h,081h,081h,0ffh,080h	; 9a41  .f.g.O.fKd`.....
	defb 064h,062h,00fh,067h,001h,05bh,09ah,03ch,014h,060h,0ffh,080h	; 9a51  db.g.[.<.`..

; ----------------------------------------------------------------------
; DATOS sonido_silbato: El arbitro
;   0x9a5d..0x9a67  (10 bytes)
DATA_sonido_silbato:
	defb 062h,00fh,06bh,008h,05bh,002h,05ch,002h,06ch,060h	; 9a5d  b.k.[.\.l`

; ----------------------------------------------------------------------
; DATOS sonido_robo: Al quitar el balon
;   0x9a67..0x9a7a  (19 bytes)
DATA_sonido_robo:
	defb 064h,062h,00fh,067h,001h,071h,09ah,059h,003h,060h,003h,002h,001h,000h,0ffh,0feh	; 9a67  db.g.q.Y.`......
	defb 0fdh,0fch,080h	; 9a77

; ======================================================================
; CODIGO 0x9a7a..0x9d12  (664 bytes)
; ======================================================================


pide_la_clave:		; Hasta que se acierta
	call prepara_la_pantalla		;9a7a   ; borra variables y pone SCREEN 2
	call mira_la_clave		;9a7d   ; Z si los cuatro son los que tocan
	jr nz,pide_la_clave_1		;9a80   ; no: adelante, a 0x9A83: cian sobre negro
	ret			;9a82   ; fin de pide_la_clave
pide_la_clave_1:
	call colores_de_la_clave		;9a83   ; cian sobre negro
	call inventa_la_clave		;9a86   ; una fila y una columna al azar, y los cuatro simbolos que les tocan
pide_la_clave_2:
	call pinta_la_clave		;9a89   ; los diez simbolos y el texto
	xor a			;9a8c   ; A a cero, para el simbolo donde esta el cursor
	ld (09d52h),a		;9a8d   ; guarda el simbolo donde esta el cursor
	ld (09d53h),a		;9a90   ; guarda cuantos simbolos van puestos
	call pinta_cursor		;9a93   ; bajo el simbolo
pide_la_clave_3:
	call mando_de_la_clave		;9a96   ; los cursores y RETURN
	ld a,(08aedh)		;9a99   ; las teclas del menu
	bit 3,a		;9a9c   ; derecha?
	jr z,pide_la_clave_4		;9a9e   ; no: adelante, a 0x9AA3: las teclas del menu
	call cursor_a_la_derecha		;9aa0   ; si no es el ultimo
pide_la_clave_4:
	ld a,(08aedh)		;9aa3   ; las teclas del menu
	bit 2,a		;9aa6   ; izquierda?
	jr z,pide_la_clave_5		;9aa8   ; no: adelante, a 0x9AAD: las teclas del menu
	call cursor_a_la_izquierda		;9aaa   ; si no es el primero
pide_la_clave_5:
	ld a,(08aedh)		;9aad   ; las teclas del menu
	bit 0,a		;9ab0   ; arriba?
	jr z,pide_la_clave_6		;9ab2   ; no: adelante, a 0x9AB7: las teclas del menu
	call cursor_arriba		;9ab4   ; A la primera fila
pide_la_clave_6:
	ld a,(08aedh)		;9ab7   ; las teclas del menu
	bit 1,a		;9aba   ; abajo?
	jr z,pide_la_clave_7		;9abc   ; no: adelante, a 0x9AC1: las teclas del menu
	call cursor_abajo		;9abe   ; A la segunda fila
pide_la_clave_7:
	ld a,(08aedh)		;9ac1   ; las teclas del menu
	bit 4,a		;9ac4   ; disparo?
	jr z,pide_la_clave_3		;9ac6   ; no: atras, a 0x9A96: los cursores y RETURN
	call pon_simbolo		;9ac8   ; el elegido, debajo
	ld a,(09d53h)		;9acb   ; cuantos simbolos van puestos
	cp 004h		;9ace   ; cuantos simbolos van puestos: 4?
	jr nz,pide_la_clave_3		;9ad0   ; no: atras, a 0x9A96: los cursores y RETURN
	call mira_la_clave		;9ad2   ; Z si los cuatro son los que tocan
	jr nz,pide_la_clave_2		;9ad5   ; no: atras, a 0x9A89: los diez simbolos y el texto
	ret			;9ad7   ; fin de pide_la_clave
cursor_a_la_derecha:		; Si no es el ultimo
	ld a,(09d52h)		;9ad8   ; el simbolo donde esta el cursor
	cp 009h		;9adb   ; el simbolo donde esta el cursor: 9?
	jr nz,cursor_a_la_derecha_1		;9add   ; no: adelante, a 0x9AE0: lo quita
	ret			;9adf   ; fin de cursor_a_la_derecha
cursor_a_la_derecha_1:
	call borra_cursor		;9ae0   ; lo quita
	ld a,(09d52h)		;9ae3   ; el simbolo donde esta el cursor
	inc a			;9ae6   ; el simbolo donde esta el cursor + 1
	ld (09d52h),a		;9ae7   ; guarda el simbolo donde esta el cursor
	call pinta_cursor		;9aea   ; bajo el simbolo
	call espera_que_suelte		;9aed   ; las teclas de la clave
	ret			;9af0   ; fin de cursor_a_la_derecha
cursor_a_la_izquierda:		; Si no es el primero
	ld a,(09d52h)		;9af1   ; el simbolo donde esta el cursor
	cp 000h		;9af4   ; el simbolo donde esta el cursor: 0?
	jr nz,cursor_a_la_izquierda_1		;9af6   ; no: adelante, a 0x9AF9: lo quita
	ret			;9af8   ; fin de cursor_a_la_izquierda
cursor_a_la_izquierda_1:
	call borra_cursor		;9af9   ; lo quita
	ld a,(09d52h)		;9afc   ; el simbolo donde esta el cursor
	dec a			;9aff   ; el simbolo donde esta el cursor - 1
	ld (09d52h),a		;9b00   ; guarda el simbolo donde esta el cursor
	call pinta_cursor		;9b03   ; bajo el simbolo
	call espera_que_suelte		;9b06   ; las teclas de la clave
	ret			;9b09   ; fin de cursor_a_la_izquierda
cursor_arriba:		; A la primera fila
	ld a,(09d52h)		;9b0a   ; el simbolo donde esta el cursor
	cp 005h		;9b0d   ; el simbolo donde esta el cursor: 5?
	jr nc,cursor_arriba_1		;9b0f   ; no: adelante, a 0x9B12: lo quita
	ret			;9b11   ; fin de cursor_arriba
cursor_arriba_1:
	call borra_cursor		;9b12   ; lo quita
	ld a,(09d52h)		;9b15   ; el simbolo donde esta el cursor
	sub 005h		;9b18   ; el simbolo donde esta el cursor - 5
	ld (09d52h),a		;9b1a   ; guarda el simbolo donde esta el cursor
	call pinta_cursor		;9b1d   ; bajo el simbolo
	call espera_que_suelte		;9b20   ; las teclas de la clave
	ret			;9b23   ; fin de cursor_arriba
cursor_abajo:		; A la segunda fila
	ld a,(09d52h)		;9b24   ; el simbolo donde esta el cursor
	cp 005h		;9b27   ; el simbolo donde esta el cursor: 5?
	jr c,cursor_abajo_1		;9b29   ; si: adelante, a 0x9B2C: lo quita
	ret			;9b2b   ; fin de cursor_abajo
cursor_abajo_1:
	call borra_cursor		;9b2c   ; lo quita
	ld a,(09d52h)		;9b2f   ; el simbolo donde esta el cursor
	add a,005h		;9b32   ; el simbolo donde esta el cursor + 5
	ld (09d52h),a		;9b34   ; guarda el simbolo donde esta el cursor
	call pinta_cursor		;9b37   ; bajo el simbolo
	call espera_que_suelte		;9b3a   ; las teclas de la clave
	ret			;9b3d   ; fin de cursor_abajo
pon_simbolo:		; El elegido, debajo; y se apunta
	ld hl,(09d52h)		;9b3e   ; el simbolo donde esta el cursor
	ld h,000h		;9b41   ; H a cero, para multiplicar solo L
	add hl,hl			;9b43   ; x 2: el simbolo donde esta el cursor
	ld de,09d16h		;9b44   ; los diez simbolos
	add hl,de			;9b47   ; HL + los diez simbolos
	ld e,(hl)			;9b48   ; E, byte bajo: cuantos simbolos van puestos
	inc hl			;9b49   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;9b4a   ; D, byte alto: cuantos simbolos van puestos
	ld bc,00054h		;9b4b   ; columna 84
	ld a,(09d53h)		;9b4e   ; cuantos simbolos van puestos
	add a,a			;9b51   ; x 2: cuantos simbolos van puestos
	ld l,a			;9b52   ; cuantos simbolos van puestos + cuantos simbolos, a L
	add a,a			;9b53   ; x 2: cuantos simbolos van puestos
	add a,l			;9b54   ; cuantos simbolos van puestos + cuantos + cuantos simbolos van puestos + cuantos
	add a,a			;9b55   ; cuantos simbolos van puestos + cuantos + cuantos simbolos van puestos + cuantos
	add a,a			;9b56   ; cuantos simbolos van puestos + cuantos + cuantos simbolos van puestos + cuantos
	ld l,a			;9b57   ; cuantos simbolos van puestos + cuantos simbolos, a L
	ld h,000h		;9b58
	add hl,bc			;9b5a   ; HL + BC
	push hl			;9b5b   ; HL pasa a BC
	pop bc			;9b5c   ; y ya esta en BC
	ex de,hl			;9b5d   ; HL pasa a DE, y al reves
	ld de,00092h		;9b5e   ; linea 146
	call pinta_simbolo		;9b61   ; dos columnas por C lineas
	ld iy,09d5eh		;9b64   ; los cuatro simbolos puestos
	ld de,(09d53h)		;9b68   ; cuantos simbolos van puestos
	ld d,000h		;9b6c   ; D a cero: solo cuenta E
	add iy,de		;9b6e   ; IY, 146 mas: a lo que sigue
	ld a,(09d52h)		;9b70   ; el simbolo donde esta el cursor
	ld (iy+000h),a		;9b73   ; guarda su sitio entre los cuatro
	ld a,(09d53h)		;9b76   ; cuantos simbolos van puestos
	inc a			;9b79   ; cuantos simbolos van puestos + 1
	ld (09d53h),a		;9b7a   ; guarda cuantos simbolos van puestos
	call espera_que_suelte		;9b7d   ; las teclas de la clave
	ret			;9b80   ; fin de pon_simbolo
mira_la_clave:		; Z si los cuatro son los que tocan
	ld ix,09d5ah		;9b81   ; los cuatro simbolos que tocan
	ld iy,09d5eh		;9b85   ; los cuatro simbolos puestos
	ld a,(ix+000h)		;9b89   ; el primero que toca
	cp (iy+000h)		;9b8c   ; el primero puesto
	jr nz,mira_la_clave_1		;9b8f   ; no: adelante, a 0x9BA7: los cursores y RETURN
	ld a,(ix+001h)		;9b91   ; el segundo que toca
	cp (iy+001h)		;9b94   ; el segundo puesto
	jr nz,mira_la_clave_1		;9b97   ; no: adelante, a 0x9BA7: los cursores y RETURN
	ld a,(ix+002h)		;9b99   ; el tercero que toca
	cp (iy+002h)		;9b9c   ; el tercero puesto
	jr nz,mira_la_clave_1		;9b9f   ; no: adelante, a 0x9BA7: los cursores y RETURN
	ld a,(ix+003h)		;9ba1   ; el cuarto que toca
	cp (iy+003h)		;9ba4   ; el cuarto puesto
mira_la_clave_1:
	ret			;9ba7   ; fin de mira_la_clave
espera_que_suelte:		; Las teclas de la clave
	call mando_de_la_clave		;9ba8   ; los cursores y RETURN
	ld a,(08aedh)		;9bab   ; las teclas del menu
	or a			;9bae   ; las teclas del menu: es cero?
	jr nz,espera_que_suelte		;9baf   ; no: las teclas de la clave
	ret			;9bb1   ; fin de espera_que_suelte
pinta_cursor:		; Bajo el simbolo
	call sitio_del_simbolo		;9bb2   ; B y C, el elegido
	ld hl,(09d12h)		;9bb5   ; el cursor de la clave
	jp pinta_simbolo		;9bb8   ; dos columnas por C lineas
borra_cursor:		; Lo quita
	call sitio_del_simbolo		;9bbb   ; B y C, el elegido
	ld hl,(09d14h)		;9bbe   ; el cursor borrado
	jp pinta_simbolo		;9bc1   ; dos columnas por C lineas
sitio_del_simbolo:		; B y C, el elegido
	ld hl,(09d52h)		;9bc4   ; el simbolo donde esta el cursor
	ld h,000h		;9bc7   ; H a cero, para multiplicar solo L
	add hl,hl			;9bc9   ; x 4: el simbolo donde esta el cursor
	add hl,hl			;9bca   ; x 4: el simbolo donde esta el cursor
	ld iy,09d2ah		;9bcb   ; donde va cada simbolo
	ex de,hl			;9bcf   ; HL pasa a DE: donde va cada simbolo
	add iy,de		;9bd0   ; IY + DE
	ld c,(iy+000h)		;9bd2   ; columna del simbolo
	ld b,(iy+001h)		;9bd5   ; columna, byte alto
	ld e,(iy+002h)		;9bd8   ; linea del simbolo
	ld d,(iy+003h)		;9bdb   ; linea, byte alto
	ret			;9bde   ; fin de sitio_del_simbolo
pinta_la_clave:		; Los diez simbolos y el texto
	ld c,038h		;9bdf   ; columna: 0x38
	ld b,014h		;9be1   ; 20 vueltas
	call dir_vram		;9be3   ; DE, la direccion de B y C en la pantalla
	push de			;9be6   ; guarda DE mientras llama a llena_un_rectangulo
	ex de,hl			;9be7   ; HL pasa a DE: DE, la direccion de B y C en la pantalla
	ld a,000h		;9be8   ; con que: 0
	ld c,048h		;9bea
	ld b,024h		;9bec   ; 36 vueltas
	call llena_un_rectangulo		;9bee   ; B y C de medidas, con A
	pop de			;9bf1   ; DE otra vez: donde va cada simbolo
	ld iy,09d2ah		;9bf2   ; donde va cada simbolo
	ld ix,09d16h		;9bf6   ; los diez simbolos
	ld b,00ah		;9bfa   ; 10 vueltas
pinta_la_clave_1:
	push iy		;9bfc   ; guarda IY mientras llama a pinta_simbolo
	push ix		;9bfe   ; guarda IX mientras llama a pinta_simbolo
	push bc			;9c00   ; guarda BC mientras llama a pinta_simbolo
	ld c,(iy+000h)		;9c01   ; columna del simbolo
	ld b,(iy+001h)		;9c04   ; columna, byte alto
	ld l,(iy+002h)		;9c07   ; linea del simbolo
	ld h,(iy+003h)		;9c0a   ; linea, byte alto
	ld de,0ffeeh		;9c0d   ; linea 238
	add hl,de			;9c10   ; HL + DE
	ex de,hl			;9c11   ; HL pasa a DE, y al reves
	ld l,(ix+000h)		;9c12   ; su dibujo
	ld h,(ix+001h)		;9c15   ; su dibujo, byte alto
	call pinta_simbolo		;9c18   ; dos columnas por C lineas
	pop bc			;9c1b   ; BC otra vez, como en 0x9C00
	pop ix		;9c1c   ; IX otra vez, como en 0x9BFE
	pop iy		;9c1e   ; IY otra vez, como en 0x9BFC
	ld de,00002h		;9c20   ; 2: para sumarlo
	add ix,de		;9c23   ; IX, 2 mas: a lo que sigue
	ld de,00004h		;9c25   ; 4: para sumarlo
	add iy,de		;9c28   ; IY, 4 mas: a lo que sigue
	djnz pinta_la_clave_1		;9c2a   ; repite desde 0x9BFC, 10 vueltas: columna del simbolo
	ld c,04ch		;9c2c   ; columna: 0x4C
	ld b,082h		;9c2e   ; linea: 0x82
	call dir_vram		;9c30   ; DE, la direccion de B y C en la pantalla
	push de			;9c33   ; guarda DE mientras llama a llena_un_rectangulo
	ex de,hl			;9c34   ; HL pasa a DE: DE, la direccion de B y C en la pantalla
	ld c,030h		;9c35
	ld b,01eh		;9c37
	ld a,000h		;9c39   ; con que: 0
	call llena_un_rectangulo		;9c3b   ; B y C de medidas, con A
	pop de			;9c3e   ; DE otra vez: INTRODUZCA LA CLAVE DE ACCESO
	ld iy,09d62h		;9c3f   ; INTRODUZCA LA CLAVE DE ACCESO
	call escribe_en_la_clave		;9c43   ; un texto
	ld iy,09d83h		;9c46   ; FILA
	call escribe_en_la_clave		;9c4a   ; un texto
	ld iy,09d92h		;9c4d   ; COLUMNA
	call escribe_en_la_clave		;9c51   ; un texto
	ld iy,09da1h		;9c54   ; USE LAS TECLAS DEL CURSOR
	call escribe_en_la_clave		;9c58   ; un texto
	ret			;9c5b   ; fin de pinta_la_clave
escribe_en_la_clave:		; Un texto
	jp escribe_texto		;9c5c   ; letra a letra, hasta el cero
inventa_la_clave:		; Una fila y una columna al azar, y los cuatro simbolos que les tocan
	ld a,r		;9c5f
	ld e,a			;9c61
	ld d,000h		;9c62
	ld a,01ah		;9c64   ; entre cuanto: 0x1A
	call resto		;9c66   ; C, el resto de dividir DE entre A
	ld a,c			;9c69   ; el resto, a A
	ld (09d56h),a		;9c6a   ; guarda la fila de la tarjeta
	add a,041h		;9c6d   ; el resto + 0x41
	ld (09d90h),a		;9c6f   ; guarda la letra de la fila, en su texto
	ld a,r		;9c72
	ld e,a			;9c74   ; el resto, a E
	ld a,009h		;9c75   ; entre cuanto: 9
	ld d,000h		;9c77
	call resto		;9c79   ; C, el resto de dividir DE entre A
	ld a,c			;9c7c   ; el resto, a A
	ld (09d58h),a		;9c7d   ; guarda la columna de la tarjeta
	add a,031h		;9c80   ; el resto + 0x31
	ld (09d9fh),a		;9c82   ; guarda la cifra de la columna, en su texto
	ld iy,09d5ah		;9c85   ; los cuatro simbolos que tocan
	ld a,000h		;9c89
	ld hl,(09d56h)		;9c8b   ; la fila de la tarjeta
	ld de,(09d58h)		;9c8e   ; la columna de la tarjeta
	add hl,hl			;9c92   ; x 16: la columna de la tarjeta
	add hl,hl			;9c93   ; x 16: la columna de la tarjeta
	add hl,hl			;9c94   ; x 16: la columna de la tarjeta
	add hl,hl			;9c95   ; x 16: la columna de la tarjeta
	ex de,hl			;9c96   ; HL pasa a DE: la fila de la tarjeta
	add hl,hl			;9c97   ; x 32: la columna de la tarjeta
	add hl,hl			;9c98   ; la columna de la tarjeta x 2, y quedan 3
	add hl,hl			;9c99   ; la columna de la tarjeta x 2, y quedan 2
	add hl,hl			;9c9a   ; la columna de la tarjeta x 2, y quedan 1
	add hl,hl			;9c9b   ; la columna de la tarjeta x 2, y ya esta
	ld a,(09d54h)		;9c9c   ; el numero de version de la clave: 3
	add a,a			;9c9f   ; x 8: de version de la clave: 3
	add a,a			;9ca0   ; x 8: de version de la clave: 3
	add a,a			;9ca1   ; x 8: de version de la clave: 3
	ld c,a			;9ca2   ; el numero de version de la + + el numero de, a C
	ld b,000h		;9ca3   ; B a cero: solo cuenta C
	add hl,bc			;9ca5   ; la columna de la tarjeta + BC
	add hl,de			;9ca6   ; la columna de la tarjeta + la fila de la tarjeta
	ex de,hl			;9ca7   ; HL pasa a DE, y al reves
	ld a,00ah		;9ca8   ; entre cuanto: 0x0A
	call resto		;9caa   ; C, el resto de dividir DE entre A
	ld (iy+000h),c		;9cad   ; guarda el simbolo que toca
	inc iy		;9cb0   ; IY al byte siguiente
	ld hl,(09d56h)		;9cb2   ; la fila de la tarjeta
	ld de,(09d58h)		;9cb5   ; la columna de la tarjeta
	inc hl			;9cb9   ; HL al byte siguiente de la fila de la tarjeta
	add hl,hl			;9cba   ; x 16: la columna de la tarjeta
	add hl,hl			;9cbb   ; x 16: la columna de la tarjeta
	add hl,hl			;9cbc   ; x 16: la columna de la tarjeta
	add hl,hl			;9cbd   ; x 16: la columna de la tarjeta
	add hl,de			;9cbe   ; la fila de la tarjeta + la columna de la tarjeta
	ld bc,00008h		;9cbf   ; 8: para sumarlo
	add hl,bc			;9cc2   ; la fila de la tarjeta + 8: para sumarlo
	ld de,(09d54h)		;9cc3   ; el numero de version de la clave: 3
	add hl,de			;9cc7   ; la fila de la tarjeta + el numero de version de la clave: 3
	ex de,hl			;9cc8   ; HL pasa a DE: la fila de la tarjeta
	ld a,00ah		;9cc9   ; entre cuanto: 0x0A
	call resto		;9ccb   ; C, el resto de dividir DE entre A
	ld (iy+000h),c		;9cce   ; guarda el simbolo que toca
	inc iy		;9cd1   ; IY al byte siguiente
	ld bc,00004h		;9cd3   ; 4: para sumarlo
	ld hl,(09d56h)		;9cd6   ; la fila de la tarjeta
	ld de,(09d58h)		;9cd9   ; la columna de la tarjeta
	add hl,hl			;9cdd   ; x 2: la columna de la tarjeta
	ex de,hl			;9cde   ; HL pasa a DE: la fila de la tarjeta
	add hl,hl			;9cdf   ; x 2: la columna de la tarjeta
	add hl,bc			;9ce0   ; la columna de la tarjeta + 4: para sumarlo
	add hl,de			;9ce1   ; la columna de la tarjeta + la fila de la tarjeta
	ex de,hl			;9ce2   ; HL pasa a DE, y al reves
	ld hl,(09d54h)		;9ce3   ; el numero de version de la clave: 3
	add hl,hl			;9ce6   ; x 4: de version de la clave: 3
	add hl,hl			;9ce7   ; x 4: de version de la clave: 3
	add hl,de			;9ce8   ; el numero de version de la clave: 3 + la columna de la tarjeta
	add hl,hl			;9ce9   ; x 16: de version de la clave: 3
	add hl,hl			;9cea   ; x 16: de version de la clave: 3
	add hl,hl			;9ceb   ; x 16: de version de la clave: 3
	add hl,hl			;9cec   ; el numero de version de la clave: 3 x 2, y ya esta
	ex de,hl			;9ced   ; HL pasa a DE: el numero de version de la clave: 3
	ld a,00ah		;9cee   ; entre cuanto: 0x0A
	call resto		;9cf0   ; C, el resto de dividir DE entre A
	ld (iy+000h),c		;9cf3   ; guarda el simbolo que toca
	inc iy		;9cf6   ; IY al byte siguiente
	ld hl,(09d58h)		;9cf8   ; la columna de la tarjeta
	add hl,hl			;9cfb   ; x 2: la columna de la tarjeta
	ld de,00003h		;9cfc   ; lo que se divide: 3
	add hl,de			;9cff   ; la columna de la tarjeta + lo que se divide: 3
	ex de,hl			;9d00   ; HL pasa a DE: la columna de la tarjeta
	ld hl,(09d56h)		;9d01   ; la fila de la tarjeta
	ld b,000h		;9d04   ; B a cero: solo cuenta C
	add hl,bc			;9d06   ; la fila de la tarjeta + BC
	add hl,de			;9d07   ; la fila de la tarjeta + la columna de la tarjeta
	ex de,hl			;9d08   ; HL pasa a DE: la fila de la tarjeta
	ld a,00ah		;9d09   ; entre cuanto: 0x0A
	call resto		;9d0b   ; C, el resto de dividir DE entre A
	ld (iy+000h),c		;9d0e   ; guarda el simbolo que toca
	ret			;9d11   ; fin de inventa_la_clave

; ----------------------------------------------------------------------
; DATOS cursores_de_la_clave: El que se ve y el que borra
;   0x9d12..0x9d16  (4 bytes)
DATA_cursores_de_la_clave:
	defb 0fch,09fh,004h,0a0h	; 9d12

; ----------------------------------------------------------------------
; DATOS simbolos: Donde esta cada uno
;   0x9d16..0x9d2a  (20 bytes)
DATA_simbolos:
	defb 0a8h,09eh,0cah,09eh,0ech,09eh,00eh,09fh,030h,09fh,052h,09fh,074h,09fh,096h,09fh	; 9d16  ........0.R.t...
	defb 0b8h,09fh,0dah,09fh	; 9d26

; ----------------------------------------------------------------------
; DATOS sitios_de_los_simbolos: Dos filas de cinco
;   0x9d2a..0x9d52  (40 bytes)
DATA_sitios_de_los_simbolos:
	defb 048h,000h,035h,000h,060h,000h,035h,000h,078h,000h,035h,000h,090h,000h,035h,000h	; 9d2a  H.5.`.5.x.5...5.
	defb 0a8h,000h,035h,000h,048h,000h,04eh,000h,060h,000h,04eh,000h,078h,000h,04eh,000h	; 9d3a  ..5.H.N.`.N.x.N.
	defb 090h,000h,04eh,000h,0a8h,000h,04eh,000h	; 9d4a  ..N...N.

; ----------------------------------------------------------------------
; DATOS clave: El cursor, cuantos van, la fila, la columna, los cuatro que
;   tocan y los cuatro puestos
;   0x9d52..0x9d62  (16 bytes)
DATA_clave:
	defb 000h,000h,003h,000h,000h,000h,000h,000h,001h,000h,002h,000h,003h,000h,004h,000h	; 9d52  ................

; ----------------------------------------------------------------------
; DATOS textos_de_la_clave: INTRODUZCA LA CLAVE DE ACCESO, FILA, COLUMNA y USE
;   LAS TECLAS DEL CURSOR
;   0x9d62..0x9dbf  (93 bytes)
DATA_textos_de_la_clave:
	defb 0ffh,008h,008h,049h,04eh,054h,052h,04fh,044h,055h,05ah,043h,041h,020h,04ch,041h	; 9d62  ...INTRODUZCA LA
	defb 020h,043h,04ch,041h,056h,045h,020h,044h,045h,020h,041h,043h,043h,045h,053h,04fh	; 9d72   CLAVE DE ACCESO
	defb 000h,0ffh,060h,058h,046h,049h,04ch,041h,020h,020h,020h,020h,020h,020h,041h,000h	; 9d82  ..`XFILA      A.
	defb 0ffh,068h,058h,043h,04fh,04ch,055h,04dh,04eh,041h,020h,020h,020h,038h,000h,0ffh	; 9d92  .hXCOLUMNA   8..
	defb 0b8h,010h,055h,053h,045h,020h,04ch,041h,053h,020h,054h,045h,043h,04ch,041h,053h	; 9da2  ..USE LAS TECLAS
	defb 020h,044h,045h,04ch,020h,043h,055h,052h,053h,04fh,052h,020h,000h	; 9db2   DEL CURSOR .

; ======================================================================
; CODIGO 0x9dbf..0x9e9a  (219 bytes)
; ======================================================================


resto:		; C, el resto de dividir DE entre A
	push hl			;9dbf   ; guarda HL: el bucle lo gasta
	ld b,010h		;9dc0   ; 16 vueltas
	ld c,000h		;9dc2
	ld l,a			;9dc4
resto_1:
	rl e		;9dc5   ; E: a la izquierda, con el acarreo
	rl d		;9dc7   ; D: a la izquierda, con el acarreo
	rl c		;9dc9   ; C: a la izquierda, con el acarreo
	ld a,c			;9dcb
	sub l			;9dcc
	jr c,resto_2		;9dcd   ; si: adelante, a 0x9DD0
	ld c,a			;9dcf
resto_2:
	djnz resto_1		;9dd0   ; repite desde 0x9DC5, 16 vueltas
	pop hl			;9dd2   ; HL otra vez, como en 0x9DBF
	ret			;9dd3   ; fin de resto
prepara_la_pantalla:		; Borra variables y pone SCREEN 2
	ld hl,08f12h		;9dd4   ; el panel de arriba
	ld de,08ad6h		;9dd7   ; los colores del trozo de pista
	call borra_de_a		;9dda   ; de DE a HL, a cero
	jp pon_pantalla		;9ddd   ; colores, SCREEN 2 e interrupciones
colores_de_la_clave:		; Cian sobre negro
	ld de,00000h		;9de0   ; donde: 0
	ld bc,01800h		;9de3   ; cuantos bytes: 0x1800
	call borra_vram		;9de6   ; BC bytes desde DE, a cero
	ld de,02000h		;9de9   ; donde: 0x2000
	ld bc,01800h		;9dec   ; cuantos bytes: 0x1800
	ld a,070h		;9def   ; con que: 0x70
	jp llena_vram		;9df1   ; BC bytes desde DE, con A
pinta_simbolo:		; Dos columnas por C lineas
	ld b,e			;9df4   ; linea para dir_vram
	push hl			;9df5   ; guarda HL mientras llama a dir_vram
	call dir_vram		;9df6   ; DE, la direccion de B y C en la pantalla
	pop hl			;9df9   ; HL otra vez, como en 0x9DF5
	ld b,(hl)			;9dfa
	inc hl			;9dfb   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;9dfc
	inc hl			;9dfd   ; HL al byte siguiente, para la proxima
pinta_simbolo_1:
	push bc			;9dfe   ; guarda BC mientras llama a a_vram y linea_de_abajo
	push de			;9dff   ; guarda DE, que saldra en HL
	ex de,hl			;9e00   ; HL pasa a DE, y al reves
pinta_simbolo_2:
	ld a,(de)			;9e01   ; lee el byte que toca: A en la direccion HL de la VRAM
	call a_vram		;9e02   ; A en la direccion HL de la VRAM
	inc de			;9e05   ; DE al byte siguiente, para la proxima
	ld a,008h		;9e06
	add a,l			;9e08
	ld l,a			;9e09
	djnz pinta_simbolo_2		;9e0a   ; repite desde 0x9E01, B vueltas: A en la direccion HL de la VRAM
	pop hl			;9e0c   ; HL, con lo que habia en DE
	push de			;9e0d   ; guarda DE, que saldra en HL
	call linea_de_abajo		;9e0e   ; HL, la linea siguiente de la pantalla
	ex de,hl			;9e11   ; HL pasa a DE: HL, la linea siguiente de la pantalla
	pop hl			;9e12   ; HL, con lo que habia en DE
	pop bc			;9e13   ; BC otra vez, como en 0x9DFE
	dec c			;9e14
	jr nz,pinta_simbolo_1		;9e15   ; no: atras, a 0x9DFE: A en la direccion HL de la VRAM
	ret			;9e17   ; fin de pinta_simbolo
mando_de_la_clave:		; Los cursores y RETURN
	ld e,000h		;9e18
	ld hl,09e9dh		;9e1a   ; las teclas de la clave
	call lee_teclas		;9e1d   ; A, las teclas de la lista HL
	ld (08aedh),a		;9e20   ; guarda las teclas del menu
	ret			;9e23   ; fin de mando_de_la_clave
escribe_texto:		; Letra a letra, hasta el cero
	ld a,(iy+000h)		;9e24   ; la letra, o una orden
	or a			;9e27   ; la letra, o una orden: es cero?
	ret z			;9e28   ; sale de escribe_texto si es cero: la letra, o una orden
	cp 0ffh		;9e29   ; es 0xFF?
	jp nz,escribe_texto_1		;9e2b   ; no: adelante, a 0x9E33: 1
	call orden_de_sitio_2		;9e2e   ; 0xFF
	jr escribe_texto		;9e31   ; letra a letra, hasta el cero
escribe_texto_1:
	cp 001h		;9e33   ; la letra, o una orden: 1?
	jr nz,escribe_texto_2		;9e35   ; no: adelante, a 0x9E3C: donde va la letra
	call orden_de_color		;9e37   ; 1
	jr escribe_texto		;9e3a   ; letra a letra, hasta el cero
escribe_texto_2:
	ld de,(09e9ah)		;9e3c   ; donde va la letra
	call pinta_letra		;9e40   ; ocho lineas
	ld de,(09e9ah)		;9e43   ; donde va la letra
	ld hl,00008h		;9e47   ; 8: a lo que se suma
	add hl,de			;9e4a   ; 8: a lo que se suma + donde va la letra
	ld (09e9ah),hl		;9e4b   ; guarda donde va la letra
	inc iy		;9e4e   ; IY al byte siguiente
	jr escribe_texto		;9e50   ; letra a letra, hasta el cero
orden_de_color:		; 1: el color
	ld a,(iy+001h)		;9e52   ; la linea, o el color
	ld (09e9ch),a		;9e55   ; guarda el color de la letra
	ld de,00002h		;9e58   ; 2: para sumarlo
	add iy,de		;9e5b   ; IY, 2 mas: a lo que sigue
	ret			;9e5d   ; fin de orden_de_color
orden_de_sitio_2:		; 0xFF: la linea y la columna
	ld b,(iy+001h)		;9e5e   ; la linea, o el color
	ld c,(iy+002h)		;9e61   ; la columna
	ld de,00003h		;9e64   ; 3: para sumarlo
	add iy,de		;9e67   ; IY, 3 mas: a lo que sigue
	call dir_vram		;9e69   ; DE, la direccion de B y C en la pantalla
	ld (09e9ah),de		;9e6c   ; guarda donde va la letra
	ret			;9e70   ; fin de orden_de_sitio_2
busca_letra_2:		; HL, su dibujo
	ld hl,00123h		;9e71   ; el dibujo del espacio
	cp 000h		;9e74   ; 0?
	ret z			;9e76   ; sale de busca_letra_2 si es igual
	cp 020h		;9e77   ; 0x20?
	ret z			;9e79   ; sale de busca_letra_2 si es igual
	ld h,000h		;9e7a   ; H a cero, para multiplicar solo L
	cp 041h		;9e7c   ; 0x41?
	jr nc,busca_letra_2_2		;9e7e   ; no: adelante, a 0x9E8D: los dibujos de las letras
	ld bc,0012bh		;9e80   ; los dibujos de las cifras
	sub 030h		;9e83   ; A - 0x30
busca_letra_2_1:
	ld l,a			;9e85
	ld h,000h		;9e86   ; H a cero, para multiplicar solo L
	add hl,hl			;9e88   ; HL x 2, y quedan 2
	add hl,hl			;9e89   ; HL x 2, y quedan 1
	add hl,hl			;9e8a   ; HL x 2, y ya esta
	add hl,bc			;9e8b   ; HL + los dibujos de las cifras
	ret			;9e8c   ; fin de busca_letra_2
busca_letra_2_2:
	sub 041h		;9e8d   ; A - 0x41
	ld bc,0017bh		;9e8f   ; los dibujos de las letras
	jr busca_letra_2_1		;9e92   ; atras, a 0x9E85
pinta_letra:		; Ocho lineas
	call busca_letra_2		;9e94   ; HL, su dibujo
	jp pinta_cifra_1		;9e97   ; atras, a 0x88B2: 8 vueltas

; ----------------------------------------------------------------------
; DATOS sitio_del_texto: Donde va la letra, y su color
;   0x9e9a..0x9e9d  (3 bytes)
DATA_sitio_del_texto:
	defb 0ffh,0ffh,0ffh	; 9e9a

; ----------------------------------------------------------------------
; DATOS teclas_de_la_clave: Los cursores y RETURN
;   0x9e9d..0x9ea8  (11 bytes)
DATA_teclas_de_la_clave:
	defb 005h,045h,001h,046h,002h,044h,004h,047h,008h,03fh,010h	; 9e9d  .E.F.D.G.?.

; ----------------------------------------------------------------------
; DATOS dibujos_de_los_simbolos: Diez, de dos columnas por dieciseis lineas;
;   los pisa el cuadro
;   0x9ea8..0x9ffc  (340 bytes)
DATA_dibujos_de_los_simbolos:
	defb 002h,010h,000h,000h,007h,008h,018h,0d4h,027h,022h,048h,084h,090h,044h,090h,048h	; 9ea8  ........'"H..D.H
	defb 090h,048h,090h,048h,090h,048h,090h,04ah,048h,085h,027h,021h,018h,0d2h,007h,00ch	; 9eb8  .H.H.H.JH.'!....
	defb 000h,000h,002h,010h,001h,0e0h,006h,010h,009h,0c8h,012h,024h,012h,024h,012h,0c8h	; 9ec8  ...........$.$..
	defb 013h,010h,012h,0c8h,012h,024h,012h,024h,012h,024h,012h,024h,011h,0c8h,012h,010h	; 9ed8  .....$.$.$.$....
	defb 013h,0e0h,01eh,000h,002h,010h,000h,000h,020h,00fh,050h,011h,088h,022h,0b4h,044h	; 9ee8  ........ .P..".D
	defb 04ah,088h,005h,010h,002h,020h,004h,040h,008h,0a0h,011h,052h,022h,02dh,044h,011h	; 9ef8  J.... .@...R"-D.
	defb 088h,00ah,0f0h,004h,000h,000h,002h,010h,003h,0e0h,004h,018h,009h,0c4h,009h,032h	; 9f08  ...............2
	defb 004h,0cch,007h,030h,008h,0c8h,013h,024h,024h,012h,024h,012h,024h,012h,024h,012h	; 9f18  ...0...$$.$.$.$.
	defb 012h,024h,009h,0c8h,006h,030h,001h,0c0h,002h,010h,001h,0c0h,006h,030h,009h,0c8h	; 9f28  .$...0.......0..
	defb 012h,024h,024h,024h,024h,03ch,027h,080h,010h,080h,027h,080h,024h,03ch,024h,024h	; 9f38  .$$$$<'...'.$<$$
	defb 012h,024h,009h,0c8h,006h,030h,001h,0c0h,000h,000h,002h,010h,001h,0c0h,001h,040h	; 9f48  .$...0.........@
	defb 007h,070h,009h,048h,013h,064h,025h,052h,025h,052h,025h,052h,025h,052h,025h,052h	; 9f58  .p.H.d%R%R%R%R%R
	defb 025h,052h,013h,064h,009h,048h,007h,070h,001h,040h,001h,0c0h,002h,010h,018h,008h	; 9f68  %R.d.H.p.@......
	defb 024h,014h,054h,022h,032h,022h,00ah,044h,009h,044h,005h,088h,004h,090h,002h,020h	; 9f78  $.T"2".D.D..... 
	defb 002h,020h,002h,040h,004h,040h,004h,040h,002h,080h,001h,000h,000h,000h,002h,010h	; 9f88  . .@.@.@........
	defb 021h,0c0h,056h,030h,089h,0c8h,0a2h,024h,064h,012h,024h,012h,024h,012h,024h,012h	; 9f98  !.V0...$d.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,03ch,011h,000h,00ah,000h,004h	; 9fa8  $.$.$.$.$.<.....
	defb 002h,010h,000h,000h,006h,000h,009h,000h,010h,080h,021h,000h,019h,000h,009h,000h	; 9fb8  ..........!.....
	defb 009h,000h,009h,000h,009h,000h,009h,010h,009h,028h,008h,0c8h,004h,010h,003h,0e0h	; 9fc8  .........(......
	defb 000h,000h,002h,010h,000h,000h,006h,070h,009h,088h,013h,024h,025h,052h,025h,052h	; 9fd8  .......p...$%R%R
	defb 025h,052h,025h,052h,025h,052h,025h,052h,013h,064h,009h,048h,007h,070h,001h,040h	; 9fe8  %R%R%R%R.d.H.p.@
	defb 002h,020h,001h,0c0h	; 9ff8

; ----------------------------------------------------------------------
; DATOS dibujos_del_cursor: La raya, y la raya borrada
;   0x9ffc..0xa00c  (16 bytes)
DATA_dibujos_del_cursor:
	defb 002h,003h,0ffh,0ffh,080h,001h,0ffh,0ffh,002h,003h,000h,000h,000h,000h,000h,000h	; 9ffc  ................

; ----------------------------------------------------------------------
; DATOS relleno_2: Sin usar en la cinta; despues, el cuadro
;   0xa00c..0xb000  (4084 bytes)
DATA_relleno_2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a00c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a01c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a02c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a03c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a04c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a05c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a06c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a07c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a08c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a09c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a10c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a11c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a12c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a13c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a14c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a15c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a16c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a17c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a18c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a19c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a20c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a21c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a22c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a23c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a24c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a25c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a26c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a27c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a28c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a29c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a30c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a31c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a32c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a33c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a34c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a35c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a36c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a37c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a38c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a39c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a40c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a41c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a42c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a43c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a44c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a45c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a46c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a47c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a48c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a49c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a50c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a51c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a52c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a53c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a54c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a55c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a56c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a57c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a58c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a59c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a60c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a61c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a62c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a63c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a64c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a65c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a66c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a67c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a68c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a69c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a70c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a71c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a72c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a73c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a74c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a75c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a76c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a77c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a78c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a79c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a80c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a81c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a82c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a83c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a84c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a85c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a86c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a87c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a88c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a89c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a90c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a91c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a92c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a93c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a94c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a95c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a96c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a97c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a98c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a99c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa2c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa8c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aabc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aacc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aadc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aafc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab2c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab8c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abcc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abdc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abfc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac2c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac8c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; accc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acdc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acfc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad2c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad8c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adcc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; addc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adfc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae2c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae8c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aeac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aebc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aecc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aedc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aeec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aefc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af2c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af8c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afcc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afdc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afec  ................
	defb 0ffh,0ffh,0ffh,0ffh	; affc
