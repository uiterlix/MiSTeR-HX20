; Made by tables.py.
figures FDB f_knight1
        FCB 8,24
        FDB f_knight2
        FCB 8,24
        FDB f_bat1
        FCB 8,26
        FDB f_bat2
        FCB 8,26
        FDB f_ghost1
        FCB 8,24
        FDB f_ghost2
        FCB 8,24
        FDB f_soldier1
        FCB 8,24
        FDB f_soldier2
        FCB 8,24
        FDB f_statue
        FCB 8,24
        FDB f_slime1
        FCB 8,24
        FDB f_slime2
        FCB 8,24
        FDB f_rider1
        FCB 10,24
        FDB f_rider2
        FCB 10,24
        FDB f_orbw
        FCB 8,24
        FDB f_orbs
        FCB 8,24
        FDB f_orbb
        FCB 8,24
        FDB f_bang1
        FCB 8,26
        FDB f_bang2
        FCB 8,26
        FDB f_block
        FCB 8,24
        FDB f_coin
        FCB 8,24
        FDB f_crown
        FCB 8,24
        FDB f_clock
        FCB 8,24
        FDB f_star
        FCB 8,24
        FDB f_shield
        FCB 3,26
        FDB f_beast00
        FCB 24,24
        FDB f_beast01
        FCB 24,24
        FDB f_beast02
        FCB 24,29
        FDB f_beast10
        FCB 24,24
        FDB f_beast11
        FCB 24,24
        FDB f_beast12
        FCB 24,29
        FDB f_beast20
        FCB 24,24
        FDB f_beast21
        FCB 24,24
        FDB f_beast22
        FCB 24,29
F_KNIGHT1 EQU 0
f_knight1 FCB $00,$00,$EE,$EE,$D3,$FF,$73,$FF,$77,$FF,$D3,$FF,$EE,$FE,$30,$30
F_KNIGHT2 EQU 1
f_knight2 FCB $00,$00,$6E,$6E,$53,$7F,$F3,$FF,$F7,$FF,$D3,$FF,$6E,$7E,$30,$30
F_BAT1  EQU 2
f_bat1  FCB $07,$07,$1E,$1F,$1C,$1F,$36,$3F,$36,$3F,$1C,$1F,$1E,$1F,$07,$07
F_BAT2  EQU 3
f_bat2  FCB $3C,$3C,$1E,$3E,$0E,$3E,$0D,$3F,$0D,$3F,$0E,$3E,$1E,$3E,$3C,$3C
F_GHOST1 EQU 4
f_ghost1 FCB $7C,$7C,$82,$FE,$4D,$FF,$41,$FF,$8D,$FF,$41,$FF,$82,$FE,$7C,$7C
F_GHOST2 EQU 5
f_ghost2 FCB $7C,$7C,$82,$FE,$4D,$FF,$81,$FF,$4D,$FF,$41,$FF,$82,$FE,$7C,$7C
F_SOLDIER1 EQU 6
f_soldier1 FCB $7F,$7F,$10,$7F,$F7,$FF,$39,$FF,$39,$FF,$FF,$FF,$86,$86,$00,$00
F_SOLDIER2 EQU 7
f_soldier2 FCB $7F,$7F,$10,$7F,$37,$7F,$F9,$FF,$F9,$FF,$3F,$3F,$06,$06,$00,$00
F_STATUE EQU 8
f_statue FCB $80,$80,$DF,$DF,$F1,$FF,$C5,$FF,$D1,$FF,$F5,$FF,$DF,$DF,$80,$80
F_SLIME1 EQU 9
f_slime1 FCB $78,$78,$44,$7C,$4A,$7E,$42,$7E,$4A,$7E,$42,$7E,$44,$7C,$78,$78
F_SLIME2 EQU 10
f_slime2 FCB $00,$00,$7E,$7E,$89,$FF,$81,$FF,$89,$FF,$9E,$FE,$70,$70,$00,$00
F_RIDER1 EQU 11
f_rider1 FCB $34,$34,$1C,$3C,$9C,$BC,$78,$FC,$3F,$FF,$3D,$FF,$3F,$FF,$78,$F8
        FCB $A0,$B0,$30,$30
F_RIDER2 EQU 12
f_rider2 FCB $34,$34,$1C,$3C,$1C,$3C,$38,$3C,$7F,$7F,$BD,$FF,$7F,$FF,$B8,$B8
        FCB $20,$30,$30,$30
F_ORBW  EQU 13
f_orbw  FCB $3C,$3C,$42,$7E,$99,$FF,$99,$FF,$BD,$FF,$99,$FF,$5A,$7E,$24,$24
F_ORBS  EQU 14
f_orbs  FCB $1F,$1F,$21,$3F,$5D,$7F,$BD,$FF,$BD,$FF,$5D,$7F,$21,$3F,$1F,$1F
F_ORBB  EQU 15
f_orbb  FCB $60,$60,$7F,$7F,$61,$7F,$61,$7F,$6F,$7F,$68,$78,$68,$78,$70,$70
F_BANG1 EQU 16
f_bang1 FCB $00,$00,$14,$14,$36,$36,$08,$3E,$1A,$3E,$36,$36,$14,$14,$00,$00
F_BANG2 EQU 17
f_bang2 FCB $09,$09,$22,$2B,$10,$3B,$05,$3F,$20,$3B,$10,$3B,$0A,$2B,$29,$29
F_BLOCK EQU 18
f_block FCB $FF,$FF,$81,$FF,$85,$FF,$83,$FF,$D3,$FF,$8D,$FF,$81,$FF,$FF,$FF
F_COIN  EQU 19
f_coin  FCB $3C,$3C,$7E,$7E,$E7,$FF,$DB,$FF,$DB,$FF,$E7,$FF,$7E,$7E,$3C,$3C
F_CROWN EQU 20
f_crown FCB $BE,$BE,$B8,$BE,$B0,$BE,$BE,$BE,$BE,$BE,$B0,$BE,$B8,$BE,$BE,$BE
F_CLOCK EQU 21
f_clock FCB $81,$81,$C7,$C7,$AD,$EF,$DD,$FF,$DD,$FF,$AD,$EF,$C7,$C7,$81,$81
F_STAR  EQU 22
f_star  FCB $84,$84,$EC,$EC,$7C,$FC,$3F,$FF,$3F,$FF,$7C,$FC,$EC,$EC,$84,$84
F_SHIELD EQU 23
f_shield FCB $1F,$1F,$21,$3F,$1F,$1F
F_BEAST00 EQU 24
f_beast00 FCB $30,$30,$88,$B8,$EA,$FA,$F7,$FF,$F0,$FF,$FE,$FF,$F9,$FF,$F5,$FF
        FCB $F6,$FF,$F8,$FF,$FC,$FF,$F6,$FF,$F1,$FF,$F9,$FF,$FE,$FF,$F0,$FF
        FCB $E2,$FF,$CF,$FF,$D8,$FE,$B4,$F6,$86,$F6,$50,$F0,$50,$F0,$A0,$A0
F_BEAST01 EQU 25
f_beast01 FCB $00,$00,$1F,$1F,$7F,$7F,$F1,$FF,$E0,$FF,$E4,$FF,$E0,$FF,$F1,$FF
        FCB $FF,$FF,$BF,$FF,$9F,$FF,$BF,$FF,$F1,$FF,$E0,$FF,$E4,$FF,$E0,$FF
        FCB $F1,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$3F,$7F,$5E,$7F,$25,$3D,$18,$18
F_BEAST02 EQU 26
f_beast02 FCB $00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$03,$03,$04,$07,$07,$07
        FCB $04,$07,$07,$07,$04,$07,$07,$07,$04,$07,$07,$07,$07,$07,$07,$07
        FCB $05,$07,$01,$03,$00,$03,$01,$03,$03,$03,$00,$00,$00,$00,$00,$00
F_BEAST10 EQU 27
f_beast10 FCB $70,$70,$DC,$FC,$46,$FE,$CA,$FE,$42,$FE,$C6,$FE,$5C,$FE,$5C,$FE
        FCB $B8,$FE,$F8,$FE,$F0,$FE,$F8,$FE,$C4,$FE,$9A,$FE,$3A,$FE,$7D,$FF
        FCB $FD,$FF,$FF,$FF,$FF,$FF,$7E,$FE,$30,$B0,$80,$80,$80,$80,$00,$00
F_BEAST11 EQU 28
f_beast11 FCB $04,$04,$0E,$0E,$0C,$0E,$0E,$0E,$1C,$1E,$9E,$9E,$FD,$FF,$FB,$FF
        FCB $FF,$FF,$FF,$FF,$FF,$FF,$6F,$FF,$7F,$FF,$FF,$FF,$F6,$FF,$FE,$FF
        FCB $FE,$FF,$FE,$FF,$FE,$FF,$7E,$FF,$7E,$FF,$FF,$FF,$7F,$7F,$3F,$3F
F_BEAST12 EQU 29
f_beast12 FCB $00,$00,$00,$00,$00,$00,$04,$04,$06,$06,$03,$07,$07,$07,$07,$07
        FCB $07,$07,$00,$07,$00,$07,$00,$07,$00,$07,$04,$07,$07,$07,$07,$07
        FCB $03,$07,$07,$07,$07,$07,$06,$06,$00,$00,$00,$00,$00,$00,$00,$00
F_BEAST20 EQU 30
f_beast20 FCB $00,$00,$F8,$F8,$FC,$FC,$3E,$FE,$1E,$FE,$9F,$FF,$9F,$FF,$1F,$FF
        FCB $3F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$3F,$FF,$1F,$FF,$9F,$FF,$9F,$FF
        FCB $1F,$FF,$3E,$FE,$FE,$FE,$FC,$FC,$F8,$F8,$E0,$E0,$00,$00,$00,$00
F_BEAST21 EQU 31
f_beast21 FCB $00,$00,$07,$07,$0F,$0F,$1C,$1F,$3C,$3F,$F9,$FF,$79,$FF,$38,$FF
        FCB $FC,$FF,$27,$FF,$E3,$FF,$27,$FF,$FC,$FF,$38,$FF,$79,$FF,$F9,$FF
        FCB $FC,$FF,$FC,$FF,$FF,$FF,$3F,$3F,$1F,$1F,$0F,$0F,$00,$00,$00,$00
F_BEAST22 EQU 32
f_beast22 FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$03,$03,$06,$07
        FCB $07,$07,$06,$07,$07,$07,$06,$07,$07,$07,$06,$07,$07,$07,$07,$07
        FCB $03,$03,$03,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
texture FCB $04,$04,$42,$42,$82,$82,$04,$04,$88,$88,$44,$44,$20,$20,$24,$24
        FCB $42,$42,$02,$02,$C4,$C4,$00,$00,$8C,$8C,$40,$40,$20,$20,$20,$20
        FCB $06,$87,$6F,$36,$EF,$78,$F6,$7C,$78,$3E,$33,$86,$47,$CF,$F7,$DE
        FCB $E2,$0C,$4C,$62,$1F,$F7,$5F,$E2,$EE,$4C,$E2,$1E,$F7,$DE,$77,$EC
        FCB $33,$92,$99,$26,$0D,$0C,$40,$9E,$1E,$F3,$B3,$21,$61,$64,$65,$C0
        FCB $A1,$C2,$13,$60,$3E,$20,$E4,$32,$C6,$5C,$4B,$08,$41,$9C,$E5,$C6
        FCB $11,$11,$11,$11,$11,$11,$1F,$1F,$11,$11,$11,$11,$11,$11,$F1,$F1
        FCB $11,$11,$11,$11,$11,$11,$1F,$1F,$11,$11,$11,$11,$11,$11,$F1,$F1
ones    FCB $00,$01,$03,$07,$0F,$1F,$3F,$7F,$FF
sines   FCB $00,$00,$00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0C
        FCB $0C,$0C,$0C,$0B,$0A,$09,$08,$07,$06,$05,$04,$03,$02,$01,$00,$00
font    FCB $0E,$11,$0E,$12,$1F,$10,$19,$15,$12,$11,$15,$0A
        FCB $07,$04,$1F,$17,$15,$09,$1E,$15,$1D,$01,$1D,$03
        FCB $1F,$15,$1F,$17,$15,$0F,$1E,$05,$1E,$1F,$15,$0A
        FCB $0E,$11,$11,$1F,$11,$0E,$1F,$15,$11,$1F,$05,$01
        FCB $0E,$11,$1D,$1F,$04,$1F,$11,$1F,$11,$08,$10,$0F
        FCB $1F,$04,$1B,$1F,$10,$10,$1F,$06,$1F,$1F,$01,$1E
        FCB $0E,$11,$0E,$1F,$05,$02,$0E,$19,$1E,$1F,$05,$1A
        FCB $12,$15,$09,$01,$1F,$01,$1F,$10,$1F,$0F,$10,$0F
        FCB $1F,$0C,$1F,$1B,$04,$1B,$03,$1C,$03,$19,$15,$13
