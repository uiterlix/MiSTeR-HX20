; Messages and numbers. Needs line (22 bytes), msg, sprp, bufp, dest and powp (2
; bytes each), and cnt.

; The line at X, 22 characters, at the top of the view.
message STX sprp
        LDX #line
        STX bufp
        LDAB #2
        STAB msg
        LDAB #22
me_1    LDX sprp
        LDAA 0,X
        INX
        STX sprp
        LDX bufp
        STAA 0,X
        INX
        STX bufp
        DECB
        BNE me_1
        RTS

; D as 5, 4, 3 or 2 digits at X.
dec5    STX dest
        LDX #powers
        BRA de_1
dec4    STX dest
        LDX #powers+2
        BRA de_1
dec3    STX dest
        LDX #powers+4
        BRA de_1
dec2    STX dest
        LDX #powers+6
de_1    STX powp
        CLR cnt
de_2    SUBD 0,X
        BCS de_3
        INC cnt
        BRA de_2
de_3    ADDD 0,X
        PSHB
        PSHA
        LDAA cnt
        ADDA #'0'
        LDX dest
        STAA 0,X
        INX
        STX dest
        PULA
        PULB
        LDX powp
        INX
        INX
        CPX #powers+10
        BNE de_1
        RTS
powers  FDB 10000,1000,100,10,1
