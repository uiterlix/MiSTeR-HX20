; Text in letters of 3 x 5 dots, 4 columns each: 0-9, A-Z, / and space.
; Needs font, and bufp, sprp, dx (2 bytes) and cnt.

; 22 characters from sprp to X. (n characters: puttextn, with n in cnt)
puttext LDAA #22
        STAA cnt
puttextn STX bufp
tx_1    LDX sprp
        LDAA 0,X
        INX
        STX sprp
        LDX #blank
        CMPA #'/'
        BNE tx_0
        LDX #slash
tx_0    SUBA #'0'
        BCS tx_3
        CMPA #10
        BCS tx_2
        SUBA #'A'-'9'-1
tx_2    LDAB #3
        MUL
        ADDD #font
        XGDX
tx_3    LDD 0,X
        STD dx
        LDAA 2,X
        LDX bufp
        STAA 2,X
        LDD dx
        STD 0,X
        CLR 3,X
        LDAB #4
        ABX
        STX bufp
        DEC cnt
        BNE tx_1
        RTS
blank   FCB 0,0,0
slash   FCB $18,$04,$03
