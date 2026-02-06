newcharmap gb
charmap "0", $00
charmap "1", $01
charmap "2", $02
charmap "3", $03
charmap "4", $04
charmap "5", $05
charmap "6", $06
charmap "7", $07
charmap "8", $08
charmap "9", $09
charmap "A", $0a
charmap "B", $0b
charmap "C", $0c
charmap "D", $0d
charmap "E", $0e
charmap "F", $0f
charmap "G", $10
charmap "H", $11
charmap "I", $12
charmap "J", $13
charmap "K", $14
charmap "L", $15
charmap "M", $16
charmap "N", $17
charmap "O", $18
charmap "P", $19
charmap "Q", $1a
charmap "R", $1b
charmap "S", $1c
charmap "T", $1d
charmap "U", $1e
charmap "V", $1f
charmap "W", $20
charmap "X", $21
charmap "Y", $22
charmap "Z", $23
charmap " ", $24
charmap ".", $25
charmap ",", $26
charmap "%", $27
charmap "/", $28
charmap "'", $29
charmap "+", $2a
charmap "-", $2b
charmap "$", $2c
charmap "=", $2d
charmap "_", $2e

charmap "a", $0a
charmap "b", $0b
charmap "c", $0c
charmap "d", $0d
charmap "e", $0e
charmap "f", $0f
charmap "g", $10
charmap "h", $11
charmap "i", $12
charmap "j", $13
charmap "k", $14
charmap "l", $15
charmap "m", $16
charmap "n", $17
charmap "o", $18
charmap "p", $19
charmap "q", $1a
charmap "r", $1b
charmap "s", $1c
charmap "t", $1d
charmap "u", $1e
charmap "v", $1f
charmap "w", $20
charmap "x", $21
charmap "y", $22
charmap "z", $23

charmap "é", $0e

charmap "\n", $7f
charmap "<>", $ff

newcharmap gbcompress, gb
charmap "Joker", $80
charmap " if played\nhand contains\na ", $81
charmap "Mult", $82
charmap "Chips", $83
charmap "Played cards with", $84
charmap "when scored", $85
charmap "of a Kind", $86
charmap "if played", $87
charmap "Retrigger", $88
charmap "\n\nCurrently ", $89
charmap "held in hand", $8a
charmap " suit give\n+3 Mult when scored", $8b
charmap "Steel", $8c
charmap "Glass", $8d
charmap "discard", $8e
charmap " in ", $8f
charmap "without", $90
charmap "selected", $91
charmap "face card", $92
charmap "Planet", $93
charmap "Spectral", $94
charmap " Tag", $95
charmap "poker hand ", $96
charmap "poker hand\n", $96, $7f
charmap "\n\nMust have room", $97
charmap "Common", $98
charmap "Uncommon", $99
charmap "Blind", $9a
charmap "Spade", $9b
charmap "Diamond", $9c
charmap "Club", $9d
charmap "Heart", $9e
charmap "This Joker gains\n", $9f
charmap "Straight", $a0
charmap "Flush", $a1
charmap "\n\n", $a2
charmap "ive", $a3
charmap "ing", $a4
charmap "ion", $a5
charmap "The ", $a6
charmap "the", $a7
charmap "est", $a8
charmap "Consumable", $a9
charmap "Tarot", $aa
charmap "end of round", $ab
charmap "and ", $ac
charmap "Stats", $ad
charmap "Deck", $ae
charmap "Card", $af
charmap "Stake", $b0
charmap "Blue", $b1
charmap "Red", $b2
charmap "Green", $b3
charmap "Gold", $b4
charmap "Increases", $b5
charmap "card", $b6
charmap "Enhances", $b7
charmap "Creates up to ", $b8
charmap "random", $b9
charmap "Converts up to 3\nselected cards into\n", $ba
charmap "Holographic", $bb
charmap "-1 hand size", $bc
charmap "a random Joker", $bd
charmap "destroy all other", $be
charmap "to 1 selected\ncard in your hand", $bf
charmap "Polychrome", $c0
charmap "Next base edition\nshop Joker is free\nand becomes ", $c1
charmap "Shop has a free\n", $c2
charmap "Gives a free\nMega ", $c3

charmap "<num>", $27, $27, $27 ; insert joker's stored value
charmap "<num_pokerhand>", $27, $27, $27, $27, $27, $27, $27, $27, $27, $27, $27, $27, $27, $27, $27 ; insert joker's stored value as poker hand id
charmap "<num_rank>", $27, $27, $27, $27, $27 ; " as rank id
charmap "<num_suit>", $27, $27, $27, $27, $27, $27, $27
charmap "<num_card_rank>", $27, $27, $27, $27, $27
charmap "<num_card_suit>", $27, $27, $27, $27, $27, $27, $27
charmap "<deck_size>", $27, $27