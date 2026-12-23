; Draws a figure of up to 8 dots high: X points at the address of its columns, A
; is its top row of dots, counted from SPRITES; postx its left column, height
; its width in columns. A column is two bytes: the figure, and all it covers.
; What is outside the view is left out. Changes solid, shmul, figw, maskw (2
; bytes both), sprp and bufp.

sprite  TAB
        LDX 0,X
        STX sprp
        ANDB #7
        LDX #bits
        ABX
        LDAB 0,X
        STAB shmul
        LSRA
        LSRA
        LSRA
        LDAB #STRIDE
        MUL
        ADDD #SPRITES
        STD bufp
dc_col  LDAB postx
        CMPB #VIEW
        BCC dc_next
        LDX sprp
        LDD 0,X                 ; figure, and all that it covers
        STAB solid
        LDAB shmul
        MUL
        STD figw
        LDAA solid
        LDAB shmul
        MUL
        COMA
        COMB
        STD maskw
        LDX bufp
        LDAB postx
        ABX
        LDAA 0,X
        ANDA maskw+1
        ORAA figw+1
        STAA 0,X
        LDAA maskw
        INCA
        BEQ dc_next
        LDAB #STRIDE
        ABX
        DECA
        ANDA 0,X
        ORAA figw
        STAA 0,X
dc_next INC postx
        LDX sprp
        INX
        INX
        STX sprp
        DEC height
        BNE dc_col
        RTS
bits    FCB 1,2,4,8,16,32,64,128
