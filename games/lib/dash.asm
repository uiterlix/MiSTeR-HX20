; Needs bits (sprite.asm), solid and dashn.

; dashn dots from column A on in row B, on top of what is there.
dash    PSHA
        PSHB
        ANDB #7
        LDX #bits
        ABX
        LDAA 0,X
        STAA solid
        PULB
        LSRB
        LSRB
        LSRB
        LDAA #STRIDE
        MUL
        ADDD #SPRITES
        XGDX
        PULB
        ABX
da_1    CMPB #VIEW
        BCC da_ret
        LDAA 0,X
        ORAA solid
        STAA 0,X
        INX
        INCB
        DEC dashn
        BNE da_1
da_ret  RTS
