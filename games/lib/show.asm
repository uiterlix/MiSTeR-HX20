; The picture to the LCD. buf has for each of the four rows of bytes STRIDE (200)
; bytes: LCD (100) for the new picture, and as many as the LCD shows now. Of
; these, two at the left and the ones after VIEW columns do not show.
; Needs lcd.asm, and rowp, firstp (2 bytes), colno, first as variables.

; Compares every row of bytes with what the LCD shows, LCD further on, and sends
; the parts that differ. Up to six equal bytes between two such parts go along:
; a new start takes longer. The bytes right of the view are always equal, so
; that looking a little too far does no harm.
show    LDD #0
        STD buf+STRIDE+2+VIEW
        STD buf+2*STRIDE+2+VIEW
        STD buf+3*STRIDE+2+VIEW
        CLR pg
        LDX #buf+2
sh_row  STX rowp
        CLR colno
sh_1    LDAB colno              ; 18 at a time while they are equal
        CMPB #VIEW-17
        BCS sh_f
        JMP sh_t
sh_f
        LDD 0,X
        SUBD LCD+0,X
        BNE sd_0
        LDD 2,X
        SUBD LCD+2,X
        BNE sd_2
        LDD 4,X
        SUBD LCD+4,X
        BNE sd_4
        LDD 6,X
        SUBD LCD+6,X
        BNE sd_6
        LDD 8,X
        SUBD LCD+8,X
        BNE sd_8
        LDD 10,X
        SUBD LCD+10,X
        BNE sd_10
        LDD 12,X
        SUBD LCD+12,X
        BNE sd_12
        LDD 14,X
        SUBD LCD+14,X
        BNE sd_14
        LDD 16,X
        SUBD LCD+16,X
        BNE sd_16
        LDAB #18
        ABX
        ADDB colno
        STAB colno
        CMPB #VIEW-17
        BCS sh_f
        JMP sh_t
sd_16   LDAB #16
        BRA sh_at
sd_14   LDAB #14
        BRA sh_at
sd_12   LDAB #12
        BRA sh_at
sd_10   LDAB #10
        BRA sh_at
sd_8    LDAB #8
        BRA sh_at
sd_6    LDAB #6
        BRA sh_at
sd_4    LDAB #4
        BRA sh_at
sd_2    LDAB #2
        BRA sh_at
sd_0    CLRB
sh_at   ABX                     ; one of these two differs
        ADDB colno
        LDAA 0,X
        CMPA LCD,X
        BNE sh_diff
        INX
        INCB
        CMPB #VIEW
        BEQ sh_nx
        LDAA 0,X
sh_diff STAB first
        STX firstp
        BRA sh_2
sg_6    INX
sg_5    INX
sg_4    INX
sg_3    INX
sg_2    INX
sg_1    INX
        LDAA 0,X
sh_2    STAA LCD,X              ; one that differs
        INX
        LDAA 0,X
        CMPA LCD,X
        BNE sh_2
        LDAA 1,X
        CMPA LCD+1,X
        BNE sg_1
        LDAA 2,X
        CMPA LCD+2,X
        BNE sg_2
        LDAA 3,X
        CMPA LCD+3,X
        BNE sg_3
        LDAA 4,X
        CMPA LCD+4,X
        BNE sg_4
        LDAA 5,X
        CMPA LCD+5,X
        BNE sg_5
        LDAA 6,X
        CMPA LCD+6,X
        BNE sg_6
        PSHX                    ; X is behind the last one
        XGDX
        SUBD rowp
        STAB colno
        LDAA first
        STAA xs
        SBA
        NEGA
        STAA n
        LDX firstp
        JSR sp_1
        PULX
        JMP sh_1
sh_nx   JMP sh_next
sh_t    CMPB #VIEW              ; the rest two at a time
        BCC sh_next
        LDD 0,X
        SUBD LCD,X
        BNE sh_t0
        INX
        INX
        LDAB colno
        ADDB #2
        STAB colno
        BRA sh_t
sh_next INC pg
        LDAA pg
        CMPA #4
        BEQ sh_ret
        LDX rowp
        LDAB #STRIDE
        ABX
        JMP sh_row
sh_ret  RTS
sh_t0   CLRB
        JMP sh_at
