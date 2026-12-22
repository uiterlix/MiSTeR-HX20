; Drawing on the external display, for pacman.asm.

lx0     RMB 1           ; line: from, to, colour
ly0     RMB 1
lx1     RMB 1
ly1     RMB 1
lcol    RMB 1
gx      RMB 1           ; character: place, colour
gy      RMB 1
gcol    RMB 1
set     RMB 1           ; colour set
dig     RMB 1           ; digits: place in the table, segments to change
dseg    RMB 1
dnew    RMB 1

; ------------------------------------------------- what moves, and pills
; Takes the figure at X off the screen.
hide    STX me
        LDD SX,X
        STD nx
        CLR nvis

; Moves `me` to nx,ny with figure nspr (nvis = 0: off the screen) and takes
; the pill at `eat` away. Sends the dots that change.
update  LDX me
        LDAA VIS,X
        BEQ up_new
        LDAB nvis
        BNE up_both
        LDD SX,X                ; it goes: the window is the old place
        BRA up_one
up_new  LDAA nvis
        BNE up_1
        STAA SPR,X              ; neither: nothing to see
        LDD nx
        STD SX,X
        RTS
up_1    LDAA nx                 ; it comes: the new place
        LDAB ny
up_one  STAA wx
        STAB wy
        LDD #$0504
        BRA up_size
up_both LDAA SX,X               ; it moves: both
        LDAB nx
        BSR span
        STAA wx
        ADDB #5
        STAB ww
        LDAA SY,X
        LDAB ny
        BSR span
        STAA wy
        ADDB #4
        LDAA ww
up_size STAA ww
        STAB wh
        LDX #bufold
        JSR render
        LDX me
        LDAA nx
        STAA SX,X
        LDAA ny
        STAA SY,X
        LDAA nspr
        STAA SPR,X
        LDAA nvis
        STAA VIS,X
        LDX eat
        BEQ up_2
        CLR 0,X
        LDX #0
        STX eat
up_2    LDX #bufnew
        JSR render
        JMP differ

; A,B: the smaller of A and B, and their distance.
span    CBA
        BCS sp_1
        PSHB                    ; B is the smaller
        SBA
        TAB
        PULA
        RTS
sp_1    PSHA
        SBA
        NEGA
        TAB
        PULA
        RTS

; Draws the window in memory at X: background, pills, door, figures.
render  STX buf
        LDAB wh
        STAB cnt
        LDD #BG*257
re_1    STD 0,X
        STD 2,X
        STD 4,X
        STD 6,X
        STD 8,X
        PSHB
        LDAB #16
        ABX
        PULB
        DEC cnt
        BNE re_1
        LDAA wy                 ; the cells it touches
        LDAB #$FF
re_2    INCB
        SUBA #7
        BCC re_2
        STAB pcy
        ADDA #7                 ; line in the cell; pills are in lines 3, 4
        ADDA wh
        PSHA
        BSR re_row
        PULA
        CMPA #10
        BCS re_door
        INC pcy
        BSR re_row
re_door LDAA wy                 ; the door is on line 28, dots 41 to 47
        CMPA #29
        BCC re_figs
        ADDA wh
        CMPA #29
        BCS re_figs
        LDAA wx
        CMPA #42
        BNE re_figs
        LDAA #28
        SUBA wy
        STAA brow
        LDX buf
        LDAB #16
        MUL
        ABX
        LDD #PAC*257
        STD 0,X
        STD 2,X
        STAA 4,X
re_figs LDX #ents
re_3    LDAA VIS,X
        BEQ re_4
        LDAA SX,X               ; does it touch the window?
        SUBA wx
        STAA bcol
        ADDA #4
        TAB
        SUBB #4
        CMPA ww
        BCS re_y
        CMPB ww
        BCC re_4
re_y    LDAA SY,X
        SUBA wy
        STAA brow
        ADDA #3
        CMPA wh
        BCS re_draw
        SUBA #3
        CMPA wh
        BCC re_4
re_draw PSHX
        JSR figure
        PULX
re_4    LDAB #RECORD
        ABX
        CPX #ents+4*RECORD
        BNE re_3
        RTS

; The pills of row pcy that touch the window: in its first cell and the next.
re_row  LDAA wx
        LSRA
        LSRA
        LSRA
        STAA pcx
        BSR pilldot
        LDAA wx
        ANDA #7
        ADDA ww
        CMPA #12
        BCS re_ret
        INC pcx
        LDAA pcx
        CMPA #W
        BCS pilldot
re_ret  RTS

; The pill of cell pcx,pcy: one dot, or 3 x 2.
pilldot LDAA pcx
        LDAB pcy
        JSR cell
        LDX #pill
        ABX
        LDAA 0,X
        BEQ re_ret
        STAA sprite
        LDAA pcy
        LDAB #7
        MUL
        ADDB #3
        SUBB wy
        STAB brow
        LDAA pcx
        ASLA
        ASLA
        ASLA
        ADDA #4
        SUBA wx
        STAA bcol
        BSR plot
        LDAA sprite
        DECA
        BEQ re_ret
        DEC bcol
        BSR plot
        INC bcol
        INC bcol
        BSR plot
        INC brow
        BSR plot
        DEC bcol
        BSR plot
        DEC bcol
plot    LDAB bcol               ; a dot, if it is in the window
        CMPB ww
        BCC re_ret
        LDAA brow
        CMPA wh
        BCC re_ret
        ASLA
        ASLA
        ASLA
        ASLA
        ABA
        TAB
        LDX buf
        ABX
        LDAA #PAC
        STAA 0,X
        RTS

; Figure of record X at brow,bcol of the window.
figure  LDAA SPR,X
        LDAB #20
        MUL
        LDX #figures
        ABX
        STX sprite
        LDAA #4
        STAA cnt
fi_row  LDAA brow
        CMPA wh
        BCC fi_skip
        ASLA
        ASLA
        ASLA
        ASLA
        LDX buf
        TAB
        ABX
        LDAB bcol
        CMPB #5
        BCC fi_slow
        PSHB                    ; all five in the window?
        ADDB #5
        CMPB ww
        PULB
        BLS fi_fast
fi_slow LDAA #5
        STAA cnt2x
fi_dot  CMPB ww
        BCC fi_next
        PSHX
        LDX sprite
        LDAA 0,X
        PULX
        BMI fi_next
        PSHX
        ABX
        STAA 0,X
        PULX
fi_next INC sprite+1
        BNE fi_nc
        INC sprite
fi_nc   INCB
        DEC cnt2x
        BNE fi_dot
        BRA fi_down
fi_fast ABX
        PSHX
        LDX sprite
        LDD 0,X
        STD dots5
        LDD 2,X
        STD dots5+2
        LDAA 4,X
        STAA dots5+4
        PULX
        LDAA dots5
        BMI fi_f1
        STAA 0,X
fi_f1   LDAA dots5+1
        BMI fi_f2
        STAA 1,X
fi_f2   LDAA dots5+2
        BMI fi_f3
        STAA 2,X
fi_f3   LDAA dots5+3
        BMI fi_f4
        STAA 3,X
fi_f4   LDAA dots5+4
        BMI fi_skip
        STAA 4,X
fi_skip LDD sprite
        ADDD #5
        STD sprite
fi_down INC brow
        DEC cnt
        BEQ fi_ret
        JMP fi_row
fi_ret  RTS
cnt2x   RMB 1
dots5   RMB 5

; Sends what differs between the two windows, row by row. A run of one colour
; goes on over other dots that must change anyway: they are drawn after it.
differ  CLR row
df_row  LDAA row
        ASLA
        ASLA
        ASLA
        ASLA
        STAA bix
        ADDA ww
        STAA bend
df_1    LDAB bix
        LDX #bufold
        ABX
df_same CMPB bend
        BEQ df_next
        LDAA 128,X
        CMPA 0,X
        BNE df_run
        INX
        INCB
        BRA df_same
df_next INC row
        LDAA row
        CMPA wh
        BNE df_row
        RTS
df_run  STAA lcol               ; from here
        STAB bix
        STAB blast
df_2    INCB                    ; how far?
        INX
        CMPB bend
        BEQ df_send
        LDAA 128,X
        CMPA lcol
        BNE df_3
        CMPA 0,X
        BEQ df_2
        STAB blast
        BRA df_2
df_3    CMPA 0,X                ; another colour, and it is there already
        BNE df_2
df_send LDAB bix                ; draw it in the old window
        LDX #bufold
        ABX
        LDAA lcol
df_4    STAA 0,X
        INX
        INCB
        CMPB blast
        BLS df_4
        LDAA bix
        ANDA #15
        ADDA wx
        STAA lx0
        LDAA blast
        ANDA #15
        ADDA wx
        STAA lx1
        LDAA row
        ADDA wy
        STAA ly0
        STAA ly1
        LDAA lx0
        CMPA lx1
        BEQ df_dot
        JSR line
        JMP df_1
df_dot  JSR dot
        JMP df_1

; -------------------------------------------------------- lines and dots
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

; Dot lx0,ly0 in lcol.
dot     CLRA
        STAA pk+1
        STAA pk+3
        LDAA lx0
        STAA pk+2
        LDAA ly0
        BSR height
        STAA pk+4
        LDAA lcol
        STAA pk+5
        LDAA #$C7
        JMP send

setcol  STAA set
        STAA pk+1
        LDAA #$CF
        JMP send

; ------------------------------------------------------- the whole screen
drawall LDX #dshown
        LDAB #NDIG
da_1    CLR 0,X
        INX
        DECB
        BNE da_1
        LDAA #BG                ; all in the background colour
        STAA pk+1
        LDAA #$CA
        JSR send
        LDX #walls
da_2    LDAA 0,X
        JSR corner
        STAA lx0
        STAB ly0
        LDAA 1,X
        JSR corner
        STAA lx1
        STAB ly1
        LDAA #WALL
        STAA lcol
        PSHX
        JSR line
        PULX
        INX
        INX
        CPX #wallend
        BNE da_2
        LDD #41*256+28          ; the door
        STAA lx0
        STAB ly0
        STAB ly1
        LDAA #47
        STAA lx1
        LDAA #PAC
        STAA lcol
        JSR line
        LDX #texts
da_3    LDAA #PAC
        JSR text
        LDAA 0,X
        BNE da_3
        JSR showscor
        JSR showhigh
        JSR showlev
        JSR showlife

; Pills and figures: every cell as a window that was empty.
showall CLR pcy
sa_1    CLR pcx
sa_2    LDAA pcx
        LDAB pcy
        JSR cell
        LDX #pill
        ABX
        LDAA 0,X
        BEQ sa_4
        PSHA
        LDAA pcx
        ASLA
        ASLA
        ASLA
        ADDA #4
        STAA lx0
        LDAA pcy
        LDAB #7
        MUL
        ADDB #3
        STAB ly0
        LDAA #PAC
        STAA lcol
        PULA
        DECA
        BNE sa_3
        JSR dot
        BRA sa_4
sa_3    LDAA lx0
        DEC lx0
        INCA
        STAA lx1
        LDAA ly0
        STAA ly1
        JSR line
        INC ly0
        INC ly1
        JSR line
sa_4    INC pcx
        LDAA pcx
        CMPA #W
        BNE sa_2
        INC pcy
        LDAA pcy
        CMPA #H
        BNE sa_1
        LDX #ents
sa_5    STX me
        CLR VIS,X
        LDD SX,X
        STD nx
        LDAA SPR,X
        STAA nspr
        LDAA #1
        STAA nvis
        JSR update
        LDX me
        LDAB #RECORD
        ABX
        CPX #ents+4*RECORD
        BNE sa_5
        RTS

; Corner A (column * 16 + row) to screen place A,B.
corner  PSHA
        ANDA #15
        LDAB #7
        MUL
        PULA
        ANDA #$F0
        LSRA
        RTS

; The lives left after this one: small figures beside the level.
showlife LDAA #1
sl_1    PSHA
        LDAB #PAC
        CMPA lives
        BCS sl_2
        LDAB #BG
sl_2    STAB lcol
        ASLA
        ASLA
        ASLA
        ADDA #PX+8
        STAA lx0
        ADDA #4
        STAA lx1
        LDAA #46
        STAA ly0
        STAA ly1
sl_3    JSR line
        INC ly0
        INC ly1
        LDAA ly0
        CMPA #49
        BNE sl_3
        PULA
        INCA
        CMPA #3
        BNE sl_1
        RTS

; Message at X: two lines of text, or an empty place.
message PSHX
        BSR nomess
        PULX
        LDAA #RED
        JSR text
        LDAA 0,X
        BEQ me_ret
        LDAA #RED
        JMP text
me_ret  RTS
nomess  LDD #PX*256+53
        STAA lx0
        STAB ly0
        STAB ly1
        LDAA #126
        STAA lx1
        LDAA #BG
        STAA lcol
me_1    JSR line
        INC ly0
        INC ly1
        LDAA ly0
        CMPA #64
        BNE me_1
        RTS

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
te2     LDAA #6                 ; 6 dots on
        ADDA gx
        STAA gx
        BRA te1
te_ret  RTS

; Letter A at gx,gy: lines from the font.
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
        PULX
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
        ADDA gx
        ADDB gy
        RTS

; --------------------------------------------------------------- numbers
showlev LDAB #12
        LDAA levbcd
        BRA hex2
showscor CLRB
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
        LDAB #BG
        BCC di2
        LDAB #RED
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

; Figures of 5 x 4 dots, $FF: see through.
X_      EQU $FF
figures FCB X_,1,1,1,X_,1,1,1,1,1,1,1,1,1,1,X_,1,1,1,X_ ; 0 Pac-Man, mouth shut
        FCB 1,X_,X_,X_,1,1,1,X_,1,1,1,1,1,1,1,X_,1,1,1,X_ ; 1 up
        FCB X_,1,1,1,X_,X_,X_,1,1,1,X_,X_,1,1,1,X_,1,1,1,X_ ; 2 left
        FCB X_,1,1,1,X_,1,1,1,1,1,1,1,X_,1,1,1,X_,X_,X_,1 ; 3 down
        FCB X_,1,1,1,X_,1,1,1,X_,X_,1,1,1,X_,X_,X_,1,1,1,X_ ; 4 right
        FCB X_,1,X_,1,X_,1,1,X_,1,1,1,1,1,1,1,X_,1,1,1,X_ ; 5 as he goes: wide
        FCB X_,3,3,3,X_,3,1,3,1,3,3,3,3,3,3,3,3,3,3,3 ; 6 the ghosts
        FCB X_,0,0,0,X_,0,3,0,3,0,3,3,3,3,3,3,3,3,3,3 ; 7
        FCB X_,3,3,3,X_,3,1,3,1,3,0,0,0,0,0,0,0,0,0,0 ; 8
        FCB X_,X_,X_,X_,X_,X_,X_,1,X_,X_,X_,1,1,1,X_,X_,X_,X_,X_,X_ ; 9 small
        FCB X_,X_,X_,X_,X_,X_,1,X_,1,X_,X_,X_,X_,X_,X_,X_,X_,X_,X_,X_ ; 10 eyes
        FCB X_,0,0,0,X_,0,0,0,0,0,0,1,0,1,0,0,0,0,0,0 ; 11 fleeing
        FCB X_,1,1,1,X_,1,1,1,1,1,1,0,1,0,1,1,1,1,1,1 ; 12 almost over

; ----------------------------------------------------------------- texts
;           score              high             level
NDIG    EQU 14
digitx  FCB 92,98,104,110,116,122, 92,98,104,110,116,122, 92,98
        FCB 14,14,14,14,14,14, 29,29,29,29,29,29, 44,44
texts   FCB 92,1,"PACMAN",0
        FCB 92,8,"SCORE",0
        FCB 92,23,"HIGH",0
        FCB 92,38,"LEVEL",0
        FCB 0
t_press FCB 92,53,"PRESS",0, 92,59,"SPACE",0
t_ready FCB 92,56,"READY",0,0
t_pause FCB 92,56,"PAUSE",0,0
t_over  FCB 92,53,"GAME",0, 92,59,"OVER",0

; Letters: lines in a grid of 5 x 5, column and row in each byte; bit 7 marks
; a letter's last line.
fontix  FCB "ACDEGHILMNOPRSUVY"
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
        FDB g_U
        FDB g_V
        FDB g_Y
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
g_U     FCB $00,$03,$40,$43,$94,$34
g_V     FCB $00,$02,$40,$42,$13,$13,$33,$33,$A4,$24
g_Y     FCB $00,$01,$40,$41,$12,$12,$32,$32,$A3,$24
