; TETRIS for the Epson HX-20 with its external display.
; HD6301 machine code, called from BASIC (see ../make.py).
;
; Two programs come from this source: GFX = 0 is played with characters
; (drawn by text.asm), GFX = 1 with colour graphics (graphics.asm).
;
; The display hangs on the 38400 baud serial port, and one command takes 5 to
; 7 ms. So the program keeps a copy of what is shown and sends only the cells
; that changed.

DISP    EQU $FF5E       ; ROM: display command, X = command block
KSC     EQU $20         ; keyboard columns, low = selected
KRTN07  EQU $22         ; keyboard rows 0-7, low = pressed
KRTN89  EQU $28         ; bit 1: row 9 (SHIFT in column 5)
FRC     EQU $09         ; free-running counter, 614.4 kHz

; Times in units of 256 counts, 0.417 ms
DAS     EQU 400         ; a held key repeats after 167 ms
ARR     EQU 120         ; and then every 50 ms
SOFT    EQU 100         ; soft drop: a row every 42 ms

K_LEFT  EQU $01
K_RIGHT EQU $02
K_TURN  EQU $04
K_DOWN  EQU $08
K_DROP  EQU $10
K_PAUSE EQU $20
K_QUIT  EQU $40
        IF GFX
K_COLOR EQU $80
MARK    EQU 8           ; cells: 0 empty, 1-7 by piece, in a full row
        ELSE
MARK    EQU 2           ; cells: 0 empty, 1 taken, in a full row
        ENDIF

        ORG $0A40
        JMP start

; ------------------------------------------------------------------ data
; Display command block. The ROM puts its header in the four bytes before it
; and overwrites the first byte, so that is set for every command.
        RMB 4
        IF GFX
pk      RMB 14
        ELSE
pk      RMB 8
        ENDIF
failed  RMB 1           ; a command failed: BREAK, or no display any more

wide    RMB 1           ; characters per cell - 1
rows    RMB 1           ; height of the field
ncells  RMB 1           ; rows * 10
fx      RMB 1           ; place of the field on the screen
fy      RMB 1
panel   RMB 1           ; column of the text beside it
curx    RMB 1
cury    RMB 1

lastt   RMB 2           ; clock: FRC at the last look, and the time
clock   RMB 2
seed    RMB 2
bag     RMB 1           ; pieces already given out of the seven

keys    RMB 1           ; keys down now
newk    RMB 1           ; keys that went down since the last look
held    RMB 1           ; the same two while they are being collected
hits    RMB 1
scan    RMB 1
shift   RMB 1
reptime RMB 2           ; when a held key repeats
falltime RMB 2          ; when the piece last fell
period  RMB 2           ; time per row at this level

ptype   RMB 1           ; piece, 0-6
next    RMB 1
px      RMB 1
py      RMB 1
prot    RMB 1
tx      RMB 1           ; a place to try
ty      RMB 1
trot    RMB 1
cellix  RMB 4           ; the four cells of that place
active  RMB 1           ; a piece is falling

score   RMB 3           ; BCD
high    FCB 0,0,0
lines   RMB 2           ; BCD
level   RMB 1           ; binary, from 1
levbcd  RMB 1
tolevel RMB 1           ; lines to the next level
points  RMB 2

dcol    RMB 1
drow    RMB 1
cnt     RMB 1
cnt2    RMB 1
nfull   RMB 1
src     RMB 2
dst     RMB 2

; ------------------------------------------------------------ start, end
start   CLR failed
        JSR sndinit
        LDD #$1234
        STD seed
        LDD #$3000              ; commands go to device $30
        STD pk+1
        LDAA #$84
        JSR send
        JSR opendisp

game    JSR clrdisp
        JSR clrall
        JSR frame
        LDX #t_press
        JSR message
        CLR next                ; an I piece to look at
        JSR preview
        JSR waitgo
        BCS quit
        LDD FRC                 ; when the key came is pure chance
        ADDD seed
        STD seed
        LDX #t_blank
        JSR message
        JSR rndpiece
        STAA next
        JSR spawn
        JSR play
        LDAA failed
        BNE quit
        LDAA newk
        BITA #K_QUIT
        BNE quit
        LDX #s_over
        JSR sound
        JSR newhigh
        LDX #t_over
        JSR message
        JSR waitgo
        BCC game

; Give the display back. While BREAK is still down its commands fail: try
; again, for three seconds at most.
quit    LDAA #200
q_1     PSHA
        CLR failed
        JSR closdisp
        PULA
        TST failed
        BEQ q_ret
        LDX #2300               ; 15 ms
q_2     DEX
        BNE q_2
        DECA
        BNE q_1
q_ret   RTS

; Waits for SPACE. C set: quit instead.
waitgo  JSR getkeys
        LDAA failed
        BNE wg_quit
        LDAA newk
        BITA #K_QUIT
        BNE wg_quit
        BITA #K_DROP
        BEQ waitgo
        CLC
        RTS
wg_quit SEC
        RTS

clrall  LDX #board
        LDAB #200
ca1     CLR 0,X
        CLR 200,X
        INX
        DECB
        BNE ca1
        LDX #nshown
        LDAB #8
ca2     CLR 0,X
        INX
        DECB
        BNE ca2
        LDX #score
        LDAB #3
ca3     CLR 0,X
        INX
        DECB
        BNE ca3
        CLR lines
        CLR lines+1
        CLR bag
        CLR active
        LDAA #1
        STAA level
        STAA levbcd
        LDAA #10
        STAA tolevel
        LDD speeds
        STD period
        RTS

; ------------------------------------------------------------- the game
play    LDD clock
        STD falltime
p_loop  LDAA failed
        BNE p_end
        JSR getkeys
        LDAA newk
        BITA #K_QUIT
        BNE p_end
        BITA #K_PAUSE
        BEQ p_1
        JSR pause
        BRA p_loop
p_1     BITA #K_DROP
        BEQ p_2
        JSR harddrop
        BCS p_end               ; game over
        BRA play
p_2     BITA #K_TURN
        BEQ p_3
        JSR turn
p_3     JSR sideways

        LDX period              ; time to fall?
        LDAA keys
        BITA #K_DOWN
        BEQ p_4
        CPX #SOFT
        BCS p_4
        LDX #SOFT
p_4     STX points
        LDD clock
        SUBD falltime
        SUBD points
        BCS p_draw
        LDD clock
        STD falltime
        JSR down
        BCC p_fell
        JSR land
        BCS p_end               ; game over
        BRA play
p_fell  LDAA keys               ; a point per row for a soft drop
        BITA #K_DOWN
        BEQ p_draw
        LDD #$0001
        JSR addscore
p_draw  JSR render
        BRA p_loop
p_end   RTS

; Left and right: at once, and again and again while held.
sideways LDAA newk
        ANDA #K_LEFT|K_RIGHT
        BEQ s_held
        STAA scan
        LDD clock
        ADDD #DAS
        STD reptime
        BRA s_move
s_held  LDAA keys
        ANDA #K_LEFT|K_RIGHT
        BEQ s_ret
        STAA scan
        LDD clock
        SUBD reptime
        BMI s_ret
        LDD clock
        ADDD #ARR
        STD reptime
s_move  JSR here
        LDAA scan
        BITA #K_LEFT
        BNE s_left
        INC tx
        BRA trymove
s_left  DEC tx
trymove JSR check
        BCS s_ret
accept  LDD tx                  ; px,py = tx,ty
        STD px
        LDAA trot
        STAA prot
        CLC
s_ret   RTS

here    LDD px
        STD tx
        LDAA prot
        STAA trot
        RTS

; One row down. C set: not possible.
down    JSR here
        INC ty
        BRA trymove

; Clockwise; if that does not fit, also one place to the left or right.
turn    JSR here
        LDAA trot
        INCA
        ANDA #3
        STAA trot
        JSR trymove
        BCC s_ret
        DEC tx
        JSR trymove
        BCC s_ret
        INC tx
        INC tx
        BRA trymove

harddrop JSR down
        BCS land
        LDD #$0002
        JSR addscore
        BRA harddrop

pause   LDX #t_pause
        JSR message
pa1     JSR getkeys
        LDAA failed
        BNE pa2
        LDAA newk
        BITA #K_PAUSE|K_QUIT|K_DROP
        BEQ pa1
pa2     LDX #t_blank
        JSR message
        LDD clock
        STD falltime
        CLR newk
        RTS

; The piece stays where it is: full rows go, the next piece comes.
; C set: no room for it.
land    LDX #s_land              ; the brick lands
        JSR sound
        JSR render
        JSR here
        JSR cells
        JSR mycolor
        JSR stamp
        CLR active
        CLR nfull
        LDX #board              ; look for full rows
        LDAA rows
        STAA cnt2
l_row   PSHX
        LDAB #10
l_cell  LDAA 0,X
        BEQ l_gap
        INX
        DECB
        BNE l_cell
        PULX
        INC nfull
        LDD #MARK*257           ; full: mark it
        STD 0,X
        STD 2,X
        STD 4,X
        STD 6,X
        STD 8,X
        BRA l_next
l_gap   PULX
l_next  LDAB #10
        ABX
        DEC cnt2
        BNE l_row
        LDAA nfull
        BEQ l_done
        LDX #s_rows             ; full rows: more notes for more rows
        LDAB #4
        SUBB nfull
        ASLB
        ASLB
        ABX
        JSR sound
        JSR render              ; show the marks
        JSR collapse
        JSR count
        JSR render
l_done  JSR showscore

spawn   LDAA next
        STAA ptype
        JSR rndpiece
        STAA next
        LDD #$0300              ; column 3, row 0
        STD px
        CLR prot
        LDD clock
        STD falltime
        JSR preview
        JSR here
        JSR check
        TPA
        PSHA
        INC active
        JSR render
        PULA
        TAP
        RTS

; Marked rows go, the ones above come down.
collapse LDD #board-10
        STD src
        LDAB rows
        LDAA #10
        MUL
        ADDD src
        STD src                 ; the bottom row
        STD dst
        LDAA rows
        STAA cnt2
c_row   LDX src
        LDAA 0,X
        CMPA #MARK
        BEQ c_skip
        LDAB #5
c_copy  LDX src
        PSHB
        LDD 0,X
        INX
        INX
        STX src
        LDX dst
        STD 0,X
        INX
        INX
        STX dst
        PULB
        DECB
        BNE c_copy
        LDD dst
        SUBD #20
        STD dst
        LDD src
        SUBD #20
        BRA c_next
c_skip  LDD src
        SUBD #10
c_next  STD src
        DEC cnt2
        BNE c_row
        LDAA nfull              ; empty rows at the top
        LDAB #10
        MUL
        LDX #board
c_clr   CLR 0,X
        INX
        DECB
        BNE c_clr
        RTS

; Points and level for nfull rows.
count   LDAB nfull
        ASLB
        LDX #reward-2
        ABX
        LDD 0,X
        STD points
        LDAA level
        STAA cnt2
co1     LDD points
        JSR addscore
        DEC cnt2
        BNE co1
co2     LDAA lines+1
        ADDA #1
        DAA
        STAA lines+1
        LDAA lines
        ADCA #0
        DAA
        STAA lines
        DEC tolevel
        BNE co3
        LDAA #10
        STAA tolevel
        LDAA level
        CMPA #20
        BEQ co3
        INCA
        STAA level
        LDAA levbcd
        ADDA #1
        DAA
        STAA levbcd
        LDX #s_level
        JSR sound
        LDX period              ; the table ends with the highest speed
        CPX #240
        BEQ co3
        LDAB level
        ASLB
        LDX #speeds-2
        ABX
        LDD 0,X
        STD period
co3     DEC nfull
        BNE co2
        JMP showlines

; score += D (BCD)
addscore PSHA
        TBA
        ADDA score+2
        DAA
        STAA score+2
        PULA
        ADCA score+1
        DAA
        STAA score+1
        LDAA score
        ADCA #0
        DAA
        STAA score
        RTS

newhigh LDD score
        SUBD high
        BCS n_ret
        BNE n_new
        LDAA score+2
        CMPA high+2
        BCS n_ret
n_new   LDD score
        STD high
        LDAA score+2
        STAA high+2
        JMP showhigh
n_ret   RTS

; ------------------------------------------------------- pieces, cells
; Cells of piece ptype at tx,ty,trot to cellix. C set: outside the field.
cells   LDAB ptype
        ASLB
        ASLB
        ADDB trot
        ASLB
        ASLB
        LDX #shapes
        ABX
        STX src
        LDX #cellix
        LDAA #4
        STAA cnt
ce1     PSHX
        LDX src
        LDAB 0,X                ; row, column
        INX
        STX src
        PULX
        TBA
        ANDB #$0F
        ADDB tx
        CMPB #10
        BCC ce_out
        LSRA
        LSRA
        LSRA
        LSRA
        ADDA ty
        CMPA rows
        BCC ce_out
        PSHB
        LDAB #10
        MUL
        PULA
        ABA
        STAA 0,X
        INX
        DEC cnt
        BNE ce1
        CLC
        RTS
ce_out  SEC
        RTS

; C set: that place is taken or outside.
check   JSR cells
        BCS ch_ret
        LDX #cellix
        LDAA #4
ch1     LDAB 0,X
        PSHX
        LDX #board
        ABX
        LDAB 0,X
        PULX
        TSTB
        BNE ce_out
        INX
        DECA
        BNE ch1
        CLC
ch_ret  RTS

; B = cell value of the falling piece.
mycolor LDAB #1
        IF GFX
        ADDB ptype
        ENDIF
        RTS

; Puts B in the four cells.
stamp   TBA
        LDX #cellix
st1     LDAB 0,X
        PSHX
        LDX #board
        ABX
        STAA 0,X
        PULX
        INX
        CPX #cellix+4
        BNE st1
        RTS

; The next piece: each of the seven once before one comes again.
rndpiece LDAA bag
        CMPA #$7F
        BNE rn1
        CLR bag
rn1     LDD seed
        LSRD
        BCC rn2
        EORA #$B4
rn2     STD seed
        ANDB #7
        CMPB #7
        BEQ rn1
        LDX #bits
        ABX
        LDAA 0,X
        BITA bag
        BNE rn1
        ORAA bag
        STAA bag
        TBA
        RTS

; ------------------------------------------------------------- drawing
; Sends the cells that are not on the screen yet.
render  LDAA active
        BEQ r_diff
        JSR here
        JSR cells
        JSR mycolor
        JSR stamp
r_diff  LDX #board
        CLR drow
r_row   LDAB #10
r_cell  LDAA 0,X
        CMPA 200,X
        BEQ r_same
        STAA 200,X
        PSHB
        PSHX
        PSHA
        LDAA #10
        SBA
        STAA dcol
        PULA
        JSR drawcell
        PULX
        PULB
r_same  INX
        DECB
        BNE r_cell
        INC drow
        LDAA drow
        CMPA rows
        BNE r_row
        LDAA active
        BEQ r_ret
        JSR here
        JSR cells
        CLRB
        JSR stamp
r_ret   JMP tick

; The next piece, in the panel. nshown: what is there now.
preview LDX #nwant
        LDAB #8
pv1     CLR 0,X
        INX
        DECB
        BNE pv1
        LDAB next
        ASLB
        ASLB
        ASLB
        ASLB
        LDX #shapes
        ABX
        LDAA #4
        STAA cnt
pv2     LDAB 0,X                ; row 0 or 1 in bit 4, column 0-3
        PSHX
        TBA
        LSRA
        LSRA
        ANDA #4
        ANDB #3
        ABA
        TAB
        LDX #nwant
        ABX
        LDAA #1
        IF GFX
        ADDA next
        ENDIF
        STAA 0,X
        PULX
        INX
        DEC cnt
        BNE pv2
        CLR cnt
pv3     LDX #nwant
        LDAB cnt
        ABX
        LDAA 0,X
        CMPA 8,X
        BEQ pv4
        STAA 8,X
        JSR drawnext
pv4     INC cnt
        LDAA cnt
        CMPA #8
        BNE pv3
        RTS

        IF GFX
        INCLUDE "graphics.asm"
        ELSE
        INCLUDE "text.asm"
        ENDIF

        INCLUDE "../lib/sound.asm"

; Display command A, data in pk+1...
send    STAA pk
        LDAA failed
        BNE se_ret
        LDX #pk
        JSR DISP
        BCC se_ok
        INC failed
se_ok   BSR tick
se_ret  RTS

; ------------------------------------------------------- clock and keys
; To be called at least every 100 ms. Every display command does, so that
; no key press is lost while the program draws.
tick    BSR scankeys
        LDD FRC
        SUBD lastt
        PSHA
        CLRB
        ADDD lastt
        STD lastt
        PULB
        CLRA
        ADDD clock
        STD clock
        JMP sndtick

; Keys down (keys) and keys that went down since the last call (newk).
getkeys JSR tick
        LDAA held
        STAA keys
        LDAA hits
        CLR hits
        STAA newk
        IF GFX
        BITA #K_COLOR
        BEQ gk_ret
        JSR swapset
gk_ret
        ENDIF
        RTS

scankeys LDAB held
        PSHB
        LDAB #$F7               ; column 3: K left, L right
        JSR column
        LSRA
        LSRA
        LSRA
        ANDA #K_LEFT|K_RIGHT
        STAA scan
        LDAB #$FB               ; column 2: A turn
        BSR column
        IF GFX
        PSHA
        ENDIF
        LDAB #K_TURN
        BITA #$02
        BSR setkey
        IF GFX
        PULA
        LDAB #K_COLOR           ; C other colours
        BITA #$08
        BSR setkey
        ENDIF
        LDAB #$BF               ; column 6: SPACE drop
        BSR column
        LDAB #K_DROP
        BITA #$02
        BSR setkey
        LDAB #$EF               ; column 4: P pause, Q quit
        BSR column
        LDAB #K_PAUSE
        BITA #$01
        BSR setkey
        LDAB #K_QUIT
        BITA #$02
        BSR setkey
        LDAB #$DF               ; column 5: Z down, cursor keys
        BSR column
        STAB shift              ; bit 1: SHIFT
        LDAB #K_DOWN
        BITA #$04
        BSR setkey
        LDAB shift
        ANDB #2
        BNE k_shift
        LDAB #K_LEFT
        BITA #$80
        BSR setkey
        LDAB #K_RIGHT
        BITA #$40
        BSR setkey
        BRA k_done
k_shift LDAB #K_TURN            ; SHIFT: up and down
        BITA #$80
        BSR setkey
        LDAB #K_DOWN
        BITA #$40
        BSR setkey
k_done  LDAA scan
        STAA held
        PULB
        COMB
        STAB scan
        ANDA scan
        ORAA hits
        STAA hits
        RTS

; Z clear: B is down.
setkey  BEQ sk_ret
        ORAB scan
        STAB scan
sk_ret  RTS

; Column select B: rows 0-7 in A, rows 8-9 in B, 1 = pressed. The ROM scans
; from its interrupts, hence SEI; it leaves all columns selected.
column  SEI
        STAB KSC
        NOP
        NOP
        NOP
        NOP
        LDAA KRTN07
        LDAB KRTN89
        CLR KSC
        CLI
        COMA
        COMB
        RTS

; -------------------------------------------------------------- tables
bits    FCB 1,2,4,8,16,32,64

reward  FDB $0040,$0100,$0300,$1200

; Time per row at levels 1, 2, ...: 48, 43, 38, 33, 28, 23, 18, 13, 8 and 6
; sixtieths of a second.
speeds  FDB 1920,1720,1520,1320,1120,920,720,520,320,240

; Notes: half a period in cycles, length in 0.417 ms; 0,0 ends. s_rows starts
; at its last note for one row, one earlier for each row more.
s_land  FDB 1500,45, 2300,70, 0,0
s_rows  FDB 587,110, 466,110, 392,110, 294,260, 0,0
s_level FDB 392,150, 349,150, 311,150, 262,150, 233,320, 0,0
s_over  FDB 440,250, 494,250, 554,250, 587,250, 659,250, 740,250, 880,700, 0,0

; I O T S Z J L, four positions each, four cells of row * 16 + column.
shapes  FCB $10,$11,$12,$13, $02,$12,$22,$32, $20,$21,$22,$23, $01,$11,$21,$31
        FCB $01,$02,$11,$12, $01,$02,$11,$12, $01,$02,$11,$12, $01,$02,$11,$12
        FCB $01,$10,$11,$12, $01,$11,$12,$21, $10,$11,$12,$21, $01,$10,$11,$21
        FCB $01,$02,$10,$11, $01,$11,$12,$22, $11,$12,$20,$21, $00,$10,$11,$21
        FCB $00,$01,$11,$12, $02,$11,$12,$21, $10,$11,$21,$22, $01,$10,$11,$20
        FCB $00,$10,$11,$12, $01,$02,$11,$21, $10,$11,$12,$22, $01,$11,$20,$21
        FCB $02,$10,$11,$12, $01,$11,$21,$22, $10,$11,$12,$20, $00,$01,$11,$21

; ---------------------------------------------------- after the program
; Not in the file: filled in at the start.
endcode
board   EQU endcode     ; the field
shown   EQU board+200   ; what the screen shows (render uses 200,X)
nwant   EQU shown+200
nshown  EQU nwant+8     ; preview uses 8,X
        IF GFX
dshown  EQU nshown+8    ; segments shown of each digit
memend  EQU dshown+17
        ELSE
memend  EQU nshown+8
        ENDIF
