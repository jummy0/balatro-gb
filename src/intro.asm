INCLUDE "defines.inc"

SECTION "WRAM Variables", WRAM0
wHandsRemaining: db
wDiscardsRemaining: db
wHandSize: db
wNumCardsInHand: db
wCurAnte: db
wCurRound: db
wFavoritePokerHand: db
wMaxJokers: db
wNumJokers: db
wMaxConsumables: db
wNumConsumables: db
wStartingDeckSize: db
wDeckSize: db
wRemainingDeckSize: db
wPokerHandCounts: ds POKERHAND_NUM
wPokerHandLevels: ds POKERHAND_NUM
wfCurAnteBaseReq: ds FLOAT_SIZE
wfCurRoundReq: ds FLOAT_SIZE
wfCurScore: ds FLOAT_SIZE
wfDispChips: ds FLOAT_SIZE
wfDispMult: ds FLOAT_SIZE
wPrintTabPos: db
wMenuIndex: db
wPrintDepth: db
wRand: db

SECTION "Cards", WRAMX, BANK[1]
wHand: ds 0x400
wDeck: ds 0x400
wJokers: ds 0x400
wConsumables: ds 0x400

SECTION "Float Scratch", HRAM
hFacExp: db
hFacMant: ds (FLOAT_MANT_DIGITS * 2 + 1)
hFacCounter: db
SECTION "Intro", ROM0
  
Intro::
  
  ; clear wram
	xor  a
	ld   hl, startof("WRAM Variables")
	ld   bc, sizeof("WRAM Variables")
	call Memset

  ldh  a, [rP1]
  bit  B_PAD_B, a
  jp   z, AudioTest
  bit  B_PAD_A, a
  jr   z, :+
  jp   TextTest
: call z, FloatTest
  
  ld   a, LCDC_ENABLE | LCDC_BG_ON | LCDC_BLOCK01
	ldh  [hLCDC], a
	; And turn the LCD on!
	ldh  [rLCDC], a

.loop
  halt
  jr   .loop

AudioTest:
  ; clear wram
	xor  a
	ld   hl, startof("WRAM Variables")
	ld   bc, sizeof("WRAM Variables")
	call Memset

  ld   a, LCDC_ENABLE | LCDC_BG_ON | LCDC_BLOCK01
	ldh  [hLCDC], a
	; And turn the LCD on!
	ldh  [rLCDC], a

  ld   a, $ff
  ldh  [rAUDENA], a
  ldh  [rAUDTERM], a
  ld   a, $b0
  ldh  [rAUD1LEN], a
  ld   a, $f4
  ldh  [rAUD1ENV], a

  ld   a, 32
  ld   [wRand], a

.loop
  halt
  ld   a, [wRand]
  dec  a
  ld   [wRand], a
  jr   nz, .loop
  ld   a, 8
  ld   [wRand], a
  ld   hl, Frequencies
  ld   a, [wMenuIndex]
  ld   b, 0
  ld   c, a
  inc  a
  cp   a, 73
  jr   nz, :+
  xor  a
: ld   [wMenuIndex], a
  add  hl, bc
  add  hl, bc
  ld   a, [hli]
  ldh  [rAUD1LOW], a
  ld   a, [hli]
  set  7, a
  ldh  [rAUD1HIGH], a

  jr   .loop

TextTest::
  ; clear wram
	xor  a
	ld   hl, startof("WRAM Variables")
	ld   bc, sizeof("WRAM Variables")
	call Memset

  ld   a, LCDC_ENABLE | LCDC_BG_ON | LCDC_BLOCK01
	ldh  [hLCDC], a
	; And turn the LCD on!
	ldh  [rLCDC], a

  ld   a, $ff
  ldh  [rAUDENA], a
  ldh  [rAUDTERM], a
  ld   a, $f0
  ldh  [rAUD1SWEEP], a
  ld   a, $bf
  ldh  [rAUD1LEN], a
  ld   a, $f7
  ldh  [rAUD1ENV], a
  ld   a, $00
  ldh  [rAUD1LOW], a
  ld   a, $87
  ldh  [rAUD1HIGH], a

  call WaitVBlank
  xor  a
  jr   .print_n_beep

.loop
  halt
  call WaitVBlank
  ldh  a, [hPressedKeys]
  bit  B_PAD_LEFT, a
  jr   nz, .left
  bit  B_PAD_RIGHT, a
  jr   nz, .right
  bit  B_PAD_UP, a
  jr   nz, .up
  bit  B_PAD_DOWN, a
  jr   nz, .down
  jr   .loop
  
.left
  ld   a, [wMenuIndex]
  dec  a
  jr   .print_n_beep

.right
  ld   a, [wMenuIndex]
  inc  a
  jr   .print_n_beep

.up
  ld   a, [wMenuIndex]
  add  a, 10
  jr   .print_n_beep

.down
  ld   a, [wMenuIndex]
  sub  a, 10
  
.print_n_beep
  ld   [wMenuIndex], a
  ldh  a, [rLCDC]
  res  B_LCDC_ENABLE, a
  ldh  [rLCDC], a

  ld   a, ' '
  ld   bc, 32
  ld   hl, TILEMAP0 + 32 * 0
  call Memset

  ld   a, '_'
  ld   bc, 32
  call Memset

  ld   a, ' '
  ld   bc, 32 * 16
  call Memset

  ; print
  ld   a, [RomBank]
  push af
  ld   a, bank("Joker Names")
  ld   [rROMB0], a

  ld   a, [wMenuIndex]
  ld   hl, startof("Joker Names")
  ld   b, 0
  ld   c, a
  jr   nc, :+
  inc  b
: add  hl, bc
  add  hl, bc
  ld   e, [hl]
  inc  hl
  ld   d, [hl]
  ld   hl, TILEMAP0 + 32 * 0
  call PrintZString

  ld   a, bank("Joker Descriptions")
  ld   [rROMB0], a

  ld   a, [wMenuIndex]
  ld   hl, startof("Joker Descriptions")
  ld   b, 0
  ld   c, a
  jr   nc, :+
  inc  b
: add  hl, bc
  add  hl, bc
  ld   e, [hl]
  inc  hl
  ld   d, [hl]
  ld   hl, TILEMAP0 + 32 * 2
  call PrintZString

  pop  af
  ld   [rROMB0], a

  ld   hl, TILEMAP0 + 32 * 17
  ld   a, [wMenuIndex]
  call PrintADec

  ; beep
  ld   a, $87
  ldh  [rAUD1HIGH], a

  ldh  a, [rLCDC]
  set  B_LCDC_ENABLE, a
  ldh  [rLCDC], a

  jp   .loop


FloatTest:
  ld   de, MyString
  ld   hl, TILEMAP0 + 32 * 0
  call PrintZString

  ld   de, j7
  ld   bc, 4
  ld   hl, wfCurScore
  call Memcpy

  ld   hl, wfCurScore
  ld   de, j8
  call FMulF

  ld   de, j7
  ld   hl, TILEMAP0 + 32 * 3 + 3
  call FPrint

  ld   a, 'X'
  ld   hl, TILEMAP0 + 32 * 4 + 1
  ld   [hl], a

  ld   de, j8
  ld   hl, TILEMAP0 + 32 * 4 + 3
  call FPrint

  ld   a, '='
  ld   hl, TILEMAP0 + 32 * 5 + 1
  ld   [hl], a

  ld   de, wfCurScore
  ld   hl, TILEMAP0 + 32 * 5 + 3
  call FPrint



  ld   de, jFoo
  ld   bc, 4
  ld   hl, wfCurScore
  call Memcpy

  ld   hl, wfCurScore
  ld   de, jBar
  call FMulF

  ld   de, jBar
  ld   hl, TILEMAP0 + 32 * 7 + 3
  call FPrint

  ld   a, 'X'
  ld   hl, TILEMAP0 + 32 * 8 + 1
  ld   [hl], a

  ld   de, jFoo
  ld   hl, TILEMAP0 + 32 * 8 + 3
  call FPrint

  ld   a, '='
  ld   hl, TILEMAP0 + 32 * 9 + 1
  ld   [hl], a

  ld   de, wfCurScore
  ld   hl, TILEMAP0 + 32 * 9 + 3
  call FPrint



  ld   de, jZaz
  ld   bc, 4
  ld   hl, wfCurScore
  call Memcpy

  ld   hl, wfCurScore
  ld   de, jQux
  call FMulF

  ld   de, jZaz
  ld   hl, TILEMAP0 + 32 * 15 + 3
  call FPrint

  ld   a, 'X'
  ld   hl, TILEMAP0 + 32 * 16 + 1
  ld   [hl], a

  ld   de, jQux
  ld   hl, TILEMAP0 + 32 * 16 + 3
  call FPrint

  ld   a, '='
  ld   hl, TILEMAP0 + 32 * 17 + 1
  ld   [hl], a

  ld   de, wfCurScore
  ld   hl, TILEMAP0 + 32 * 17 + 3
  call FPrint



  ld   de, jFemf
  ld   bc, 4
  ld   hl, wfCurScore
  call Memcpy

  ld   hl, wfCurScore
  ld   de, j67
  call FMulF

  ld   de, jFemf
  ld   hl, TILEMAP0 + 32 * 11 + 3
  call FPrint

  ld   a, 'X'
  ld   hl, TILEMAP0 + 32 * 12 + 1
  ld   [hl], a

  ld   de, j67
  ld   hl, TILEMAP0 + 32 * 12 + 3
  call FPrint

  ld   a, '='
  ld   hl, TILEMAP0 + 32 * 13 + 1
  ld   [hl], a

  ld   de, wfCurScore
  ld   hl, TILEMAP0 + 32 * 13 + 3
  call FPrint

  ret

setcharmap gbcompress
MyString:
  db "i luv Joker and Mult\nand i often eat sand<>"
setcharmap gb
jFoo:
  db 0, $99, $99, $99 ;
  ds (FLOAT_SIZE - 4), $00
jBar:
  db 0, $99, $99, $99 ;
  ds (FLOAT_SIZE - 4), $00
jZaz:
  db 5, $12, $34, $56 ;
  ds (FLOAT_SIZE - 4), $00
jQux:
  db 2, $12, $50, $00 ; 
  ds (FLOAT_SIZE - 4), $00
jFemf:
  db 4, $69, $42, $00 ;
  ds (FLOAT_SIZE - 4), $00
j67:
  db 5, $67, $67, $67 ;
  ds (FLOAT_SIZE - 4), $00
j7:
  db 130, $15, $00, $00 ;
  ds (FLOAT_SIZE - 4), $00
j8:
  db 130, $33, $33, $33 ;
  ds (FLOAT_SIZE - 4), $00

; Base requirements per ante on stakes below Green
; Trailing $00 bytes are implied
AnteBaseReqsEasy:
  db 2, $10 ; 100
  db 2, $30 ; 300
  db 2, $80 ; 800
  db 3, $20 ; 2,000
  db 3, $50 ; 5,000
  db 4, $11 ; 11,000
  db 4, $20 ; 20,000
  db 4, $35 ; 35,000
  db 4, $50 ; 50,000
  db 5, $11 ; 110,000
  db 5, $56 ; 560,000
  db 6, $72 ; 7,200,000
  db 8, $30 ; 300,000,000
  db 10, $47 ; 47,000,000,000
  db 13, $29 ; 2.9e13
  db 16, $77 ; 7.7e16
  db 20, $86 ; 8.6e20
  db 25, $42 ; 4.2e25
  db 30, $92 ; 9.2e30
  db 36, $92 ; 9.2e36
  db 43, $43 ; 4.3e43
  db 50, $97 ; 9.7e50
  db 59, $10 ; 1.0e59
  db 67, $58 ; 5.8e67
  db 77, $16 ; 1.6e77
  db 87, $24 ; 2.4e87
  db 98, $19 ; 1.9e98
  db 109, $84 ; 8.4e109
  db 122, $20 ; 2.0e122
  db 135, $27 ; 2.7e135
  db 149, $21 ; 2.1e149
  db 163, $99 ; 9.9e163
  db 179, $27 ; 2.7e179
  db 195, $44 ; 4.4e195
  db 212, $44 ; 4.4e212
  db 230, $28 ; 2.8e230
  db 249, $11 ; 1.1e249
  db 255, $ff ; nan

AnteBaseReqsMed:
AnteBaseReqsHard:

; print (float)[DE] to HL
FPrint:
  push de
  ld   c, FLOAT_MANT_DIGITS - 1 ; C is the index to place our '.'
  ld   a, [de]
  cp   a, 255
  jr   z, .special
: cp   a, FLOAT_MANT_DIGITS - 1
  jr   nc, :+
  ; if `exp < FLOAT_MANT_DIGITS - 1`, adjust '.'
  cpl
  add  a, FLOAT_MANT_DIGITS
  ld   c, a
  jr   :++
: cp   a, FLOAT_E_THRESHOLD
  jr   nc, :+
  ; exponents between (FLOAT_MANT_DIGITS-1) and FLOAT_E_THRESHOLD never need '.'
  ld   c, $ff ; so send it to hell
: ld   b, FLOAT_MANT_DIGITS
.digit_loop
  bit  0, b
  jr   nz, .after_swap
  ; on odd digits, switch to next byte and swap nybbles 
  inc  de
  ld   a, [de]
  swap a
  jr   :+ ; don't load A twice
.after_swap
  ld   a, [de]
: and  a, $0f
  ld   [hli], a
  dec  b
  ld   a, b
  cp   a, c
  jr   nz, :+
  ld   a, '.'
  ld   [hli], a
: ld   a, b
  cp   a, 0
  jr   nz, .digit_loop
  pop  de ; rewind DE back to exponent
  ld   a, [de]
  cp   a, FLOAT_MANT_DIGITS
  ret  c ; if `exp < FLOAT_MANT_DIGITS` we're done!
  cp   a, FLOAT_E_THRESHOLD
  jr   c, :+ ; if `FLOAT_MANT_DIGITS ≤ exp < FLOAT_E_THRESHOLD` write trailing 0s
  ; else add e-suffix
  ld   a, 'e'
  ld   [hli], a
  ld   a, [de]
  call PrintADec
  ret
: sub  a, FLOAT_MANT_DIGITS - 1
  ld   b, a
  xor  a ; = ld a, '0'
: ld   [hli], a
  dec  b
  jr   nz, :-
  ret

.special:
  pop  de
  inc  de
  ld   a, [de]
  ld   de, sNaneinf
  ld   c, 7
  cp   a, $ff
  jr   nz, :+
  ld   c, 3
: ld   a, [de]
  ld   [hli], a
  inc  de
  dec  c
  jr   nz, :-
  ret

sNaneinf: db "naneinf"

; divide (float)[HL] by 10^D
FDivPow10:
  ld   a, [hl]
  sub  a, d
  ld   [hl], a
  ret

; multiply (float)[HL] by 10^D
FMulPow10:
  ld   a, [hl]
  add  a, d
  ld   [hl], a
  ret

; multiply (float)[HL] by (float)[DE]
FMulF:
  dprint "%ZEROCLKS%"

  ; clear float memory
  xor  a
  ld   b, sizeof("Float Scratch")
  ld   c, low(startof("Float Scratch"))
: ldh  [c], a
  inc  c
  dec  b
  jr   nz, :-

  ld   a, FLOAT_MANT_DIGITS
  ldh  [hFacCounter], a

  ; add exponents
  ld   a, [de]
  ld   b, [hl]
  add  a, b
  jr   nc, :+ ; prevent overflow
  ld   a, 255
  ld   [hl], a
  ret
: ldh  [hFacExp], a

  inc  hl
  inc  de

  ; multiply mantissæ
.outer
  ldh  a, [hFacCounter]
  bit  0, a
  jr   nz, .de_low

.de_high
  ld   a, [de]
  swap a
  jr   .de_done

.de_low
  ld   a, [de]
  inc  de

.de_done
  push de
  and  a, $0f
  ld   d, a
  push hl
  ld   b, FLOAT_MANT_DIGITS

.inner
  ld   a, low(hFacMant + FLOAT_MANT_DIGITS * 2 + 1)
  sub  a, b
  ld   c, a
  ldh  a, [hFacCounter]
  cpl
  inc  a
  add  a, c
  ld   c, a
  bit  0, b
  jr   nz, .hl_low

.hl_high
  ld   a, [hl]
  swap a
  jr   .hl_mult

.hl_low
  ld   a, [hli]

.hl_mult
  and  a, $0f
  ld   e, a
  ldh  a, [c]
  
  ; A += D * E
  push hl
  ld   h, a
  ld   a, e
  ld   e, h
  swap a
  or   a, d
  ld   h, high(TimesTable)
  ld   l, a ; times table is 256-byte aligned
  ld   a, [hl]
  add  a, e
  daa
  pop  hl

  ldh  [c], a

.test_carry
  and  a, $f0
  jr   z, .carry_done
  swap a
  ld   e, a
  ldh  a, [c]
  and  a, $0f
  ldh  [c], a
  add  a, e
  dec  c
  ldh  a, [c]
  add  a, e
  daa
  ldh  [c], a
  jr   .test_carry

.carry_done
  dec  b
  jr   nz, .inner

  pop  hl
  pop  de
  ldh  a, [hFacCounter]
  dec  a
  ldh  [hFacCounter], a
  jr   nz, .outer

  ; math is done, re-pack float
.pack
  dec  hl
  call FPack

  dprint "FMUL CLK %LASTCLKS%"
  ret ; would be faster to just `jp FPack` but i want my dprint

; pack calculated float into [HL]
FPack:
  ldh  a, [hFacExp]
  cp   a, 255 ; if exp is 255 (special) the exact mant is irrelevant
  jr   nz, :+
  ld   [hl], a
  ret
: ld   b, a
  inc  b
  ld   a, low(hFacMant)
  ld   c, a
  ccf
.test_digit
  ld   a, b
  cp   a, 255
  jr   nz, :+
  dec  c
  inc  b
  jr   .carry
: ldh  a, [c]
  and  a
  jr   nz, .carry
  inc  c
  dec  b
  jr   .test_digit

.carry
  ld   a, b
  ld   [hli], a
  
  ld   d, FLOAT_MANT_DIGITS
.copy_digits
  ldh  a, [c]
  bit  0, d
  jr   nz, .copy_low

.copy_high
  swap a
  ld   e, a
  jr   .copy_done

.copy_low
  or   a, e
  ld   [hli], a

.copy_done
  inc  c
  dec  d
  jr   nz, .copy_digits
  ret

SECTION "Times Table", ROM0, align[8]
TimesTable:
  db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, 0, 0, 0, 0, 0, 0
  db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, 0, 0, 0, 0, 0, 0
  db $00, $02, $04, $06, $08, $10, $12, $14, $16, $18, 0, 0, 0, 0, 0, 0
  db $00, $03, $06, $09, $12, $15, $18, $21, $24, $27, 0, 0, 0, 0, 0, 0
  db $00, $04, $08, $12, $16, $20, $24, $28, $32, $36, 0, 0, 0, 0, 0, 0
  db $00, $05, $10, $15, $20, $25, $30, $35, $40, $45, 0, 0, 0, 0, 0, 0
  db $00, $06, $12, $18, $24, $30, $36, $42, $48, $54, 0, 0, 0, 0, 0, 0
  db $00, $07, $14, $21, $28, $35, $42, $49, $56, $63, 0, 0, 0, 0, 0, 0
  db $00, $08, $16, $24, $32, $40, $48, $56, $64, $72, 0, 0, 0, 0, 0, 0
  db $00, $09, $18, $27, $36, $45, $54, $63, $72, $81

DebugMe:
  dprint "%ALLREGS%"
  ret

; print A to [HL] in decimal
PrintADec:
  ld   b, 0
  ld   c, 0
  ld   d, 0
.hundreds
  sub  a, 100
  jr   c, .tens
  inc  b
  jr   .hundreds
.tens
  add  a, 100
.tens_loop
  sub  a, 10
  jr   c, .ones
  inc  c
  jr   .tens_loop
.ones
  add  a, 10
  ld   d, a
  ld   a, b
  cp   a, 0
  jr   z, .digit2
  ld   [hli], a
  ld   a, c
  ld   [hli], a
  jr   .digit3
.digit2
  ld   a, c
  cp   a, 0
  jr   z, .digit3
  ld   [hli], a
.digit3
  ld   a, d
  ld   [hli], a
  ret

; print BC bytes as hex from [DE] to [HL]
PrintHex:
  ld   a, [de]
  swap a
  and  a, $0f
  ld   [hli], a
  ld   a, [de]
  and  a, $0f
  ld   [hli], a
  inc  de
  dec  bc
  ld   a, b
  or   a, c
  jr   nz, PrintHex
  ret

; print the value of BC DE to [HL] as 8 hex digits
PrintBCDEHex:
  call PrintBCHex
  call PrintDEHex
  ret

; print the value of BC to [HL] as 4 hex digits
PrintBCHex:
  ld   a, b
  swap a
  and  a, $0f
  ld   [hli], a
  ld   a, b
  and  a, $0f
  ld   [hli], a
  ld   a, c
  swap a
  and  a, $0f
  ld   [hli], a
  ld   a, c
  and  a, $0f
  ld   [hli], a
  ret

; print the value of DE to [HL] as 4 hex digits
PrintDEHex:
  ld   a, d
  swap a
  and  a, $0f
  ld   [hli], a
  ld   a, d
  and  a, $0f
  ld   [hli], a
  ld   a, e
  swap a
  and  a, $0f
  ld   [hli], a
  ld   a, e
  and  a, $0f
  ld   [hli], a
  ret

; write 0-terminated string from [DE] to [HL]
; with special substitutions for text compression
PrintZString:
  ld   a, [wPrintDepth]
  cp   a, PRINT_RECURSION_LIMIT
  ret  nc
.ready
  inc  a
  ld   [wPrintDepth], a
.loop
	ld   a, [de]
  cp   a, $ff
  jr   z, .done
  cp   a, $7f
  jr   z, .newline
  jr   c, .normal_char

.special
  ld   b, a
  ld   a, [RomBank]
  push af
  ld   a, bank("Charmap Abbreviations")
  ld   [rROMB0], a
  ld   a, b
  push de
  push hl
  
  ld   hl, startof("Charmap Abbreviations")
  sub  a, $80 ; normalize A to index into pointer array
  sla  a
  ld   b, 0
  ld   c, a
  add  hl, bc
  ld   e, [hl]
  inc  hl
  ld   d, [hl]
  pop  hl
  call PrintZString
  pop  de
  pop  af
  ld   [rROMB0], a
  jr   .next
.newline
  ; round up HL to next multiple of 32
  ld   a, l
  and  a, %11100000
  ld   l, a
  ld   bc, 32
  ld   a, [wPrintTabPos]
  add  a, c
  ld   c, a
  add  hl, bc
  jr   .next
.normal_char
  ld   [hli], a
.next
  inc  de
	jr   .loop
.done
  ld   a, [wPrintDepth]
  dec  a
  ld   [wPrintDepth], a
	ret

Frequencies:
  dw 0x000, 0x078, 0x0e3, 0x143, 0x1ad, 0x1f9, 0x25f, 0x2aa, 0x2fa, 0x342, 0x382, 0x3c4
  dw 0x400, 0x43c, 0x471, 0x4a1, 0x4d1, 0x501, 0x52b, 0x555, 0x57a, 0x59e, 0x5c1, 0x5e2
  dw 0x600, 0x61c, 0x637, 0x650, 0x66a, 0x680, 0x695, 0x6aa, 0x6bd, 0x6cf, 0x6e0, 0x6f0
  dw 0x700, 0x70e, 0x71c, 0x728, 0x734, 0x740, 0x74a, 0x755, 0x75e, 0x767, 0x770, 0x778
  dw 0x780, 0x787, 0x78d, 0x794, 0x79a, 0x7a0, 0x7a5, 0x7aa, 0x7af, 0x7b3, 0x7b8, 0x7bc
  dw 0x7c0, 0x7c3, 0x7c6, 0x7ca, 0x7cd, 0x7d0, 0x7d2, 0x7d5, 0x7d7, 0x7d9, 0x7dc, 0x7de
  dw 0x7e0, 0x7e1, 0x7e3, 0x7e5, 0x7e6, 0x7e8, 0x7e9, 0x7ea, 0x7eb, 0x7ec, 0x7ee, 0x7ef
  dw 0x7f0
.end

; the exact bank isn't super important
; but it pmo being lumped in with the text
SECTION "Tile data", ROMX, bank[2]
Tiles::
INCBIN "assets/tiles_general.2bpp"
.end::