; How the ghosts choose their way, and moving about in the maze, for both
; versions of PACMAN. The including program defines W (cells in a row; beyond
; the last one comes the first), HOUSEX, HOUSEY (middle of the ghosts' house),
; RIGHT, BOTTOM (the last cells, for the ghosts' corners), the record's fields
; and G_ names, and the tables `exits` and `home`.

; Way out of this cell in B. Hunting: the open way, not back, whose cell is
; nearest to the target. Fleeing: any.
choose  LDAA MODE,X
        CMPA #G_OUT
        BNE ch_eyes
        LDAA CX,X
        LDAB #0
        CMPA #HOUSEX
        BEQ ch_ret
        LDAB #3
        BCS ch_ret
        LDAB #1
ch_ret  RTS
ch_eyes CMPA #G_EYES
        BNE ch_free
        LDD CX,X
        JSR cell
        LDX #home
        ABX
        LDAB 0,X
        RTS
ch_free JSR ways
        LDX me
        LDAB DIR,X
        EORB #2
        STAB back
        LDAA MODE,X
        CMPA #G_FLEE
        BNE ch_hunt
        JSR random
        ANDB #3
ch_f1   INCB
        ANDB #3
        CMPB back
        BEQ ch_f1
        JSR isopen
        BEQ ch_f1
        RTS
ch_hunt JSR target
        LDAA #$FF
        STAA bestd
        CLRB
ch_h1   STAB way
        CMPB back
        BEQ ch_h3
        JSR isopen
        BEQ ch_h3
        LDX me
        LDAA way
        JSR nextby
        ADDA #16                ; the target may lie outside
        SUBA tx
        BCC ch_h2
        NEGA
ch_h2   ADDB #16
        SUBB ty
        BCC ch_h4
        NEGB
ch_h4   ABA
        CMPA bestd
        BCC ch_h3
        STAA bestd
        LDAA way
        STAA best
ch_h3   LDAB way
        INCB
        CMPB #4
        BNE ch_h1
        LDAB best
        RTS

; Where ghost gno wants to go (+16): its corner, or by its character.
target  LDAB hunt
        BEQ ta_corn
        LDD ents+CX             ; the first hunts Pac-Man
        ADDA #16
        ADDB #16
        STD tx
        LDAA gno
        CMPA #1
        BEQ ta_ret
        CMPA #2
        BNE ta_3
        LDAB ents+DIR           ; the second goes two cells before him
        ASLB
        LDX #ahead
        ABX
        LDAA tx
        ADDA 0,X
        STAA tx
        LDAA ty
        ADDA 1,X
        STAA ty
ta_ret  RTS
ta_3    LDX me                  ; the third too, but it is shy when near
        LDAA CX,X
        ADDA #16
        SUBA tx
        BCC ta_4
        NEGA
ta_4    LDAB CY,X
        ADDB #16
        SUBB ty
        BCC ta_5
        NEGB
ta_5    ABA
        CMPA #4
        BCC ta_ret
ta_corn LDAB gno
        ASLB
        LDX #corners-2
        ABX
        LDD 0,X
        STAA tx
        STAB ty
        RTS
ahead   FCB 0,-2, -2,0, 0,2, 2,0
corners FCB RIGHT+16,16, 16,16, 16,BOTTOM+16

random  LDD seed
        LSRD
        BCC ra1
        EORA #$B4
ra1     STD seed
        RTS

; ---------------------------------------------------------- in the maze
; Number of cell A,B in B.
cell    PSHA
        LDAA #W
        MUL
        PULA
        ABA
        TAB
        RTS

; Open ways out of the cell of `me`.
ways    LDX me
        LDD CX,X
        BSR cell
        LDX #exits
        ABX
        LDAA 0,X
        STAA open
        RTS

; Z clear: way B is open. Keeps B.
isopen  LDX #bits
        ABX
        LDAA 0,X
        BITA open
        RTS

; The cell that `me` goes to in A,B; nextby: way A. The tunnel leads round.
next    LDX me
        LDAA DIR,X
nextby  TAB
        LDX #steps
        ABX
        ABX
        PSHX
        LDX me
        LDD CX,X
        PULX
        ADDB 1,X
        ADDA 0,X
        BPL ne1
        LDAA #W-1
ne1     CMPA #W
        BNE ne2
        CLRA
ne2     RTS
steps   FCB 0,-1, -1,0, 0,1, 1,0
bits    FCB 1,2,4,8
