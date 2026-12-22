; Drawing with colour graphics (SCREEN 0,1), for tetris.asm.
;
; 128 x 64 dots, four colours of set 0 (green, yellow, blue, red) or set 1
; (white, cyan, magenta, orange); C changes the set. A dot is twice as wide as
; it is high in the ROM's coordinates, 3:2 on the screen. Everything is drawn
; with the display's line command ($C8), 9 data bytes, about 7 ms.
;
; A cell of the field is 4 x 3 dots: 3 x 2 lit, the rest is the gap. The two
; lines of a cell have their own colours, which tells the seven pieces apart.

GX      EQU 10          ; the field's top left dot
GY      EQU 1
PX      EQU 58          ; the panel beside it
PX2     EQU 98          ; and its second column

lx0     RMB 1           ; line: from, to, colour
ly0     RMB 1
lx1     RMB 1
ly1     RMB 1
lcol    RMB 1
ctop    RMB 1           ; cell: colours of its lines
cbot    RMB 1
gx      RMB 1           ; character: place, colour, dots per step
gy      RMB 1
gcol    RMB 1
big     RMB 1
set     RMB 1           ; colour set
dig     RMB 1           ; digits: place in the table, segments to change
dseg    RMB 1
dnew    RMB 1

opendisp LDAA #$85              ; initialise the display
        JSR send
        LDD #$0001              ; no text, colour graphics, background 0
        STD pk+1
        CLR pk+3
        LDAA #$93
        JSR send
        LDAA #20
        STAA rows
        CLR set                 ; start with the white set

; The other colour set.
swapset LDAA set
        EORA #1
        STAA set
        STAA pk+1
        LDAA #$CF
        JMP send

closdisp LDAA #$85              ; back to an empty text screen
        JMP send

clrdisp LDX #dshown
        LDAB #NDIG
cd1     CLR 0,X
        INX
        DECB
        BNE cd1
        CLR pk+1
        LDAA #$CA
        JMP send

; Line lx0,ly0 - lx1,ly1 in lcol. The display takes heights of 0-95 and
; draws at 2*N/3; N = row + (row+1)/2 is the first that hits the row.
line    CLRA
        STAA pk+1
        STAA pk+3
        STAA pk+5
        STAA pk+7
        LDAA lx0
        STAA pk+2
        LDAA ly0
        BSR height
        STAA pk+4
        LDAA lx1
        STAA pk+6
        LDAA ly1
        BSR height
        STAA pk+8
        LDAA lcol
        STAA pk+9
        LDAA #$C8
        JMP send
height  TAB
        INCB
        LSRB
        ABA
        RTS

; Cell value A at dcol,drow of the field.
drawcell BSR colours
        LDAA dcol
        ASLA
        ASLA
        ADDA #GX
        STAA lx0
        LDAA drow
        TAB
        ASLA
        ABA
        ADDA #GY
        STAA ly0
        BRA cellat

; Preview cell B (row in bit 2, column) gets value A.
drawnext BSR colours             ; keeps B
        TBA
        ANDB #3
        ASLB
        ASLB
        ADDB #PX2
        STAB lx0
        LSRA
        LSRA
        TAB
        ASLA
        ABA
        ADDA #21
        STAA ly0

; The cell with its top left dot at lx0,ly0, in ctop and cbot.
cellat  LDAA lx0
        ADDA #2
        STAA lx1
        LDAA ly0
        STAA ly1
        LDAA ctop
        STAA lcol
        JSR line
        INC ly0
        INC ly1
        LDAA cbot
        STAA lcol
        JMP line

; Colours of cell value A.
colours PSHB
        TAB
        LDX #ctops
        ABX
        LDAA 0,X
        STAA ctop
        LDAA 9,X
        STAA cbot
        PULB
        RTS
;           empty I O T S Z J L mark
ctops   FCB 0,    3,1,2,1,3,1,2,1
cbots   FCB 0,    3,1,2,3,1,2,1,1

; Walls, floor, texts and numbers.
frame   LDX #lines0
fr1     LDD 0,X
        STD lx0
        LDD 2,X
        STD lx1
        LDAA #2
        STAA lcol
        PSHX
        JSR line
        PULX
        LDAB #4
        ABX
        CPX #lines1
        BNE fr1
        LDAA #2                 ; the title in large letters
        STAA big
        LDX #t_title
        LDAA #3
        BSR text
        LDAA #1
        STAA big
        LDX #texts
fr2     LDAA #2
        BSR text
        LDAA 0,X
        BNE fr2
        JSR showscore
        JSR showhigh
        JMP showlines
lines0  FCB 7,0,7,62, 8,0,8,62, 50,0,50,62, 51,0,51,62, 9,61,49,61, 9,62,49,62
lines1

; Message at X, or none: an empty line.
message LDAA 0,X
        BNE me_text
        LDD #PX*256+58
        STD lx0
        LDD #127*256+58
        STD lx1
        CLR lcol
me1     JSR line
        INC ly0
        INC ly1
        LDAA ly0
        CMPA #63
        BNE me1
        RTS
me_text LDAA #3

; Text at X in colour A: x, y, characters, 0. X: after it.
text    STAA gcol
        LDD 0,X
        STD gx
        INX
        INX
te1     LDAA 0,X
        INX
        TSTA
        BEQ te_ret
        CMPA #' '
        BEQ te2
        PSHX
        JSR char
        PULX
te2     LDAA #6                 ; 6 dots on, 11 for large
        LDAB big
        DECB
        BEQ te3
        LDAA #11
te3     ADDA gx
        STAA gx
        BRA te1
te_ret  RTS

; Letter A at gx,gy: lines from the font, large ones with
; every dot 2 x 2.
char    LDX #fontix
        LDAB #0
ch_1    CMPA 0,X
        BEQ ch_2
        INX
        INCB
        BRA ch_1
ch_2    ASLB
        LDX #fontat
        ABX
        LDX 0,X
ch_3    LDAA 0,X
        ANDA #$7F
        BSR place
        STD lx0
        LDAA 1,X
        BSR place
        STD lx1
        LDAA gcol
        STAA lcol
        PSHX
        JSR line
        LDAA big
        DECA
        BEQ ch_4
        INC lx0
        INC lx1
        JSR line
        INC ly0
        INC ly1
        JSR line
        DEC lx0
        DEC lx1
        JSR line
ch_4    PULX
        LDAA 0,X
        INX
        INX
        TSTA
        BPL ch_3
        RTS

; Font place A (column, row) to screen place D.
place   TAB
        ANDB #$0F
        LSRA
        LSRA
        LSRA
        LSRA
        PSHA
        LDAA big
        DECA
        BEQ pl1
        ASLB
        PULA
        ASLA
        PSHA
pl1     PULA
        ADDA gx
        ADDB gy
        RTS

; --------------------------------------------------------------- numbers
showlines LDAB #12
        LDAA lines
        JSR digit
        LDAA lines+1
        BSR hex2
        LDAA levbcd
        BRA hex2
showscore CLRB
        LDX #score
        BRA show6
showhigh LDAB #6
        LDX #high
show6   LDAA #3
sh1     PSHA
        LDAA 0,X
        PSHX
        BSR hex2
        PULX
        INX
        PULA
        DECA
        BNE sh1
        RTS

; Two digits of A at digit place B and the next. B: after them.
hex2    PSHA
        LSRA
        LSRA
        LSRA
        LSRA
        BSR digit
        PULA
; Digit A at digit place B, B goes on: only the segments that change.
digit   ANDA #$0F
        PSHB
        STAB dig
        TAB
        LDX #segs
        ABX
        LDAA 0,X
        STAA dnew
        LDX #dshown
        LDAB dig
        ABX
        LDAB 0,X
        STAA 0,X
        STAB dseg
        EORA dseg               ; what differs
        STAA dseg
        LDX #digitx             ; place
        LDAB dig
        ABX
        LDAA 0,X
        LDAB NDIG,X
        STD gx
        LDX #segline
di1     LSR dnew                ; the segment's new state to C
        LDAB #0
        BCC di2
        LDAB #3
di2     STAB lcol
        LSR dseg
        BCC di3
        LDD 0,X
        ADDA gx
        ADDB gy
        STD lx0
        LDD 2,X
        ADDA gx
        ADDB gy
        STD lx1
        PSHX
        JSR line
        PULX
di3     LDAB #4
        ABX
        CPX #segline+28
        BNE di1
        PULB
        INCB
        RTS

segline FCB 1,0,3,0, 4,1,4,2, 4,4,4,5, 1,6,3,6, 0,4,0,5, 0,1,0,2, 1,3,3,3
segs    FCB $3F,$06,$5B,$4F,$66,$6D,$7D,$07,$7F,$6F
;           score              high               lines    level
NDIG    EQU 17
digitx  FCB 58,64,70,76,82,88, 58,64,70,76,82,88, 58,64,70, 98,104
        FCB 19,19,19,19,19,19, 34,34,34,34,34,34, 49,49,49, 49,49

; ----------------------------------------------------------------- texts
t_title FCB 58,1,"TETRIS",0
texts   FCB 58,13,"SCORE",0
        FCB 98,13,"NEXT",0
        FCB 58,28,"HIGH",0
        FCB 58,43,"LINES",0
        FCB 98,43,"LEVEL",0
t_blank FCB 0
t_press FCB 58,58,"PRESS SPACE",0
t_pause FCB 58,58,"PAUSED",0
t_over  FCB 58,58,"GAME OVER",0

; Letters: lines in a grid of 5 x 5, column and row in each byte; bit 7 marks
; a letter's last line.
fontix  FCB "ACDEGHILMNOPRSTUVX"
fontat  FDB g_A
        FDB g_C
        FDB g_D
        FDB g_E
        FDB g_G
        FDB g_H
        FDB g_I
        FDB g_L
        FDB g_M
        FDB g_N
        FDB g_O
        FDB g_P
        FDB g_R
        FDB g_S
        FDB g_T
        FDB g_U
        FDB g_V
        FDB g_X
g_A     FCB $01,$04,$41,$44,$10,$30,$92,$32
g_C     FCB $10,$40,$01,$03,$94,$44
g_D     FCB $00,$04,$10,$30,$41,$43,$94,$34
g_E     FCB $00,$04,$10,$40,$12,$32,$94,$44
g_G     FCB $10,$40,$01,$03,$14,$44,$42,$43,$A2,$32
g_H     FCB $00,$04,$40,$44,$92,$32
g_I     FCB $10,$30,$21,$23,$94,$34
g_L     FCB $00,$04,$94,$44
g_M     FCB $00,$04,$40,$44,$11,$11,$22,$22,$B1,$31
g_N     FCB $00,$04,$40,$44,$11,$11,$22,$22,$B3,$33
g_O     FCB $10,$30,$14,$34,$01,$03,$C1,$43
g_P     FCB $00,$04,$10,$30,$41,$41,$92,$32
g_R     FCB $00,$04,$10,$30,$41,$41,$12,$32,$33,$33,$C4,$44
g_S     FCB $10,$40,$01,$01,$12,$32,$43,$43,$84,$34
g_T     FCB $00,$40,$A1,$24
g_U     FCB $00,$03,$40,$43,$94,$34
g_V     FCB $00,$02,$40,$42,$13,$13,$33,$33,$A4,$24
g_X     FCB $00,$00,$11,$11,$22,$22,$33,$33,$44,$44,$40,$40,$31,$31,$13,$13,$84,$04
