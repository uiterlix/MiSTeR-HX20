; For a big figure that takes long to draw. Needs kept (96 bytes), keep
; (2*KEEPLEN), dest and powp (2 bytes each), cntr, cnt and dashn.

; Makes keep, the instructions that copy the big ship's part of buf to kept, and
; after it those that copy it back: LDD, STD and so on, and RTS.
makekeep LDX #keep
        CLR cntr
mp_0    LDD #buf+2+63
        STD dest
        LDD #kept
        STD powp
        LDAA #4
        STAA dashn
mp_1    LDAA #12
        STAA cnt
mp_2    LDAA #$FC               ; LDD
        STAA 0,X
        LDAA #$FD               ; STD
        STAA 3,X
        LDAA cntr
        BNE mp_3
        LDD dest
        STD 1,X
        LDD powp
        STD 4,X
        BRA mp_4
mp_3    LDD powp
        STD 1,X
        LDD dest
        STD 4,X
mp_4    LDD dest
        ADDD #2
        STD dest
        LDD powp
        ADDD #2
        STD powp
        LDAB #6
        ABX
        DEC cnt
        BNE mp_2
        LDD dest
        ADDD #STRIDE-24
        STD dest
        DEC dashn
        BNE mp_1
        LDAA #$39               ; RTS
        STAA 0,X
        INX
        INC cntr
        LDAA cntr
        CMPA #2
        BNE mp_0
        RTS
