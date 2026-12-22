; Drawing with characters, for tetris.asm.
; Screen: 80x24: a field of 10x20 cells, two characters each.
;         32x16: a field of 10x15 cells, one character each.
; A character costs two commands, the place and the character: about 9 ms.

opendisp LDAA #$85              ; initialise the display
        JSR send
        LDAA #$89               ; size of the screen
        JSR send
        LDX #size32
        LDAA pk+1
        CMPA #79
        BNE setsize
        LDX #size80
setsize LDD 0,X
        STD wide
        LDD 2,X
        STD ncells              ; and fx
        LDD 4,X
        STD fy                  ; and panel
        LDAA #$17               ; cursor off
        BRA control

clrdisp LDAA #$0C
        BRA control

closdisp LDAA #$16              ; cursor on
        JSR control
        LDAA #$0C
; Control character A to the display.
control STAA pk+1
        LDAA #$92
        JMP send

; Cell value A at dcol,drow of the field.
drawcell PSHA
        LDAA drow
        ADDA fy
        STAA cury
        LDAB dcol
        LDAA wide
        BEQ d_1
        ASLB
d_1     ADDB fx
        STAB curx
        PULB
; Cell value B at curx,cury.
drawglyph ASLB
        LDX #glyph32
        LDAA wide
        BEQ d_one
        LDX #glyph80
        ABX
        LDAA 0,X
        PSHX
        JSR putch
        PULX
        LDAA 1,X
        JMP putch
d_one   ABX
        LDAA 0,X
        JMP putch

; Preview cell B (row in bit 2, column) gets value A.
drawnext PSHA
        TBA
        LSRA
        LSRA
        ADDA fy
        ADDA #11
        STAA cury
        ANDB #3
        LDAA wide
        BEQ pv5
        ASLB
pv5     ADDB panel
        STAB curx
        PULB
        JMP drawglyph

; Walls, floor and texts.
frame   CLR drow
f_row   LDAA drow
        ADDA fy
        STAA cury
        LDAA fx
        DECA
        STAA curx
        LDAA #$86               ; |
        JSR putch
        JSR rightwall
        LDAA #$86
        JSR putch
        INC drow
        LDAA drow
        CMPA rows
        BNE f_row
        ADDA fy
        STAA cury
        LDAA fx
        DECA
        STAA curx
        LDAA #$89               ; corner, floor, corner
        JSR putch
        LDAA #10
        LDAB wide
        BEQ f_1
        ASLA
f_1     STAA cnt2
f_2     LDAA #$85
        JSR putch
        DEC cnt2
        BNE f_2
        LDAA #$8A
        JSR putch
        LDX #texts
f_text  LDAA 0,X
        BMI f_vals
        JSR putat
        BRA f_text
f_vals  JSR showscore
        JSR showhigh

showlines LDAA #7
        LDAB #6
        JSR panelat
        LDAA lines
        ANDA #$0F
        JSR digit
        LDAA lines+1
        JSR hex2
        LDAA #8
        LDAB #7
        JSR panelat
        LDAA levbcd
        BRA hex2

showscore LDAA #3
        LDX #score
        BRA show6
showhigh LDAA #5
        LDX #high
show6   CLRB
        PSHX
        JSR panelat
        PULX
        LDAB #3
sh1     LDAA 0,X
        PSHB
        PSHX
        JSR hex2
        PULX
        PULB
        INX
        DECB
        BNE sh1
        RTS

hex2    PSHA
        LSRA
        LSRA
        LSRA
        LSRA
        JSR digit
        PULA
        ANDA #$0F
digit   ORAA #$30
        JMP putch

rightwall LDAA #10
        LDAB wide
        BEQ rw1
        ASLA
rw1     ADDA fx
        STAA curx
        RTS

; Cursor to row A, column B of the panel.
panelat ADDA fy
        STAA cury
        ADDB panel
        STAB curx
        RTS

; Text at X: row in the panel, characters, 0. X: after it.
putat   LDAA 0,X
        INX
        CLRB
        JSR panelat
pt1     LDAA 0,X
        INX
        TSTA
        BEQ pt_ret
        PSHX
        BSR putch
        PULX
        BRA pt1
pt_ret  RTS

message EQU putat

; Character A at curx,cury; curx moves on.
putch   PSHA
        LDAA curx
        LDAB cury
        STD pk+1
        LDAA #$CE               ; access position
        JSR send
        PULA
        LDAB #7                 ; colour: white
        STD pk+1
        LDAA #$CD               ; character there
        INC curx
        JMP send

;            wide rows cells fx fy panel
size80  FCB 1,20,200,20,1,46
size32  FCB 0,15,150,2,0,16

glyph80 FCB "  []**"
glyph32 FCB " ",0,$8C,0,"*",0

texts   FCB 0,"T E T R I S",0
        FCB 2,"SCORE",0
        FCB 4,"HIGH",0
        FCB 7,"LINES",0
        FCB 8,"LEVEL",0
        FCB 10,"NEXT",0
        FCB $FF
t_press FCB 14,"PRESS SPACE",0
t_blank FCB 14,"           ",0
t_pause FCB 14,"PAUSED",0
t_over  FCB 14,"GAME OVER  ",0
