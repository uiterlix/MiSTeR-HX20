; A background that moves sideways. Needs dest (2 bytes), cnt and cntr.

; The instructions that copy a part of ring to buf: for each row of bytes
; LDD 0,X; STD buf+2; LDD 2,X; STD buf+4 and so on, and RTS.
makecopy LDD #buf+2
        STD dest
        LDX #copy
        LDAA #4
        STAA cntr
mk_1    CLR cnt
mk_2    LDAA #$EC               ; LDD cnt,X
        LDAB cnt
        STD 0,X
        LDAA #$FD               ; STD dest
        STAA 2,X
        LDD dest
        STD 3,X
        ADDD #2
        STD dest
        LDAB #5
        ABX
        LDAB cnt
        ADDB #2
        STAB cnt
        CMPB #VIEW
        BNE mk_2
        LDAA #$39               ; RTS
        STAA 0,X
        INX
        LDD dest
        ADDD #STRIDE-VIEW
        STD dest
        DEC cntr
        BNE mk_1
        RTS
