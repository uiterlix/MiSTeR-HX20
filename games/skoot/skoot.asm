; SKOOT for the Epson HX-20's own LCD, 120 x 32 dots. HD6301 machine code,
; called from BASIC.
;
; A board of 11 x 11 squares with blocks, floor that moves, four pieces of fruit
; to collect and four robots. The LCD shows its full width and four of its rows;
; that view follows the player. The rules are those of Skooter, a game for the
; MSX by the Bytebusters; the boards and figures are not.
;
; The board is in two layers of CELLS squares, 12 to a row, with solid squares
; around: floor (0, or 1 + the direction it moves to; bit 7: a robot has been
; there) and, OBJ further on, what stands there. Directions: 0 up, 1 right, 2
; left, 3 down, so that 3-d is the opposite. Places are in half dots, 16 to a
; square. bg is the board alone as the view shows it, a column after the other.

KSC     EQU $20         ; keyboard columns, low = selected
KRTN07  EQU $22         ; keyboard rows 0-7, low = pressed
KRTN89  EQU $28         ; bit 1: row 9 (SHIFT in column 5); bit 7: LCD ready
LCDCTL  EQU $26
LCDDATA EQU $2A
LCDSHAD EQU $4F
FRC     EQU $09         ; free-running counter, 614.4 kHz

PERIOD  EQU 96          ; for a picture, in 0.417 ms: 40 ms
SECOND  EQU 25          ; pictures
VIEW    EQU 90          ; columns: the board and a line on either side
LCD     EQU 100         ; from a byte to the same as the LCD has it
STRIDE  EQU 200         ; to the next row of bytes
SPRITES EQU buf+2-STRIDE ; where the figures' rows of dots are counted from: 8 above the view
BGCOL   EQU 6           ; bytes to a column of bg: one above the view, four, one below
LOWEST  EQU 58          ; the view's last place
PX      EQU 97          ; the panel
PWIDTH  EQU 23
K_UP    EQU $01         ; A
K_LEFT  EQU $02         ; K
K_DOWN  EQU $04         ; Z
K_RIGHT EQU $08         ; L
K_GO    EQU $10         ; SPACE: break
K_PAUSE EQU $20
K_QUIT  EQU $40
K_COLOR EQU $80         ; C: give up

TITLE   EQU 0           ; states
PLAY    EQU 1
DEAD    EQU 2
CLEARED EQU 3
OVER    EQU 4
READY   EQU 5
SHEETS  EQU 16

CELLS   EQU 157
OBJ     EQU CELLS
PLAYER  EQU $41         ; what stands on a square; 0: nothing
ROBOT   EQU $42
FRUIT   EQU $20         ; and 0 to 3
BLOCK   EQU $80         ; and 1 to 4: moves in that direction - 1; 5 plain; 6 brick
METAL   EQU $8D         ; bit 3: does not break; bits 0-2 below 6: can be pushed
SOLID   EQU $8E
BUSY    EQU $8F         ; something comes, goes or breaks
HEART   EQU $10         ; bit 4: with a heart in it

RCELL   EQU 0           ; robots
RX      EQU 1
RY      EQU 2
RCNT    EQU 3           ; half dots to the next square
RDIR    EQU 4
RTURN   EQU 5           ; which way it tries to turn: 1 or 3
RTYPE   EQU 6
RON     EQU 7
RBOX    EQU 8           ; it is boxed in
RLEN    EQU 9
MT      EQU 0           ; blocks that move by themselves: pictures left, 0: free
MCELL   EQU 1           ; where to
MKIND   EQU 2
MX      EQU 3
MY      EQU 4
MDIR    EQU 5
MLEN    EQU 6
NMOVERS EQU 8

        ORG $0A40
        JMP start

lastt   RMB 2           ; clock: FRC at the last look, and the time
clock   RMB 2
scant   RMB 2           ; when the keys were last looked at
turnt   RMB 2           ; start of this picture's time
keys    RMB 1           ; keys down now
newk    RMB 1           ; keys that went down since the last look
held    RMB 1           ; the same two while they are being collected
hits    RMB 1
scan    RMB 1
shift   RMB 1
frames  RMB 1
secs    RMB 1           ; pictures left in this second

state   RMB 1
timer   RMB 1           ; pictures left in this state
sheet   RMB 1
score   RMB 2           ; tens
best    RMB 2
lives   RMB 1
fruits  RMB 1           ; still to collect
worth   RMB 1           ; 1 to 4: which one is next
paused  RMB 1

off     RMB 1           ; the view: its first row of dots
aim     RMB 1           ; where it goes to
pan     RMB 1           ; showing the board first: 1 going down, 0 not

pcell   RMB 1           ; the player
px      RMB 1
py      RMB 1
pcnt    RMB 1           ; half dots to the next square
pstep   RMB 1           ; in a picture
pdir    RMB 1
pface   RMB 1           ; looks this way
want    RMB 1           ; direction asked for, 255: none
tapped  RMB 1
qon     RMB 1           ; a block that is pushed
qx      RMB 1
qy      RMB 1
qcell   RMB 1
qkind   RMB 1
btime   RMB 1           ; a block that breaks: pictures left
bcell   RMB 1
bx      RMB 1
by      RMB 1

hsecs   RMB 1           ; a heart: seconds left, 0: none
hx      RMB 1
hy      RMB 1
hcol    RMB 1
hrow    RMB 1
hcnt    RMB 1
hstep   RMB 1
hdir    RMB 1
power   RMB 1           ; seconds that the robots run away
quiet   RMB 1           ; seconds until they come for the player

robots  RMB 4*RLEN
movers  RMB NMOVERS*MLEN
rob     RMB 2           ; the one at work
kind    RMB 1
scanc   RMB 1           ; the square to look at next for a block that moves
fcells  RMB 4           ; the fruit's squares, 0: taken

ux      RMB 1           ; a place
uy      RMB 1
row     RMB 1
column1 RMB 1
patp    RMB 2
dstp    RMB 2
masks   RMB 2
tmp     RMB 2
way     RMB 1
tries   RMB 1
cellp   RMB 2

seed    RMB 2
cntr    RMB 1
msg     RMB 1           ; a message is shown: 1, or 2 if it is new
line    RMB 22

sprp    RMB 2           ; for sprite.asm and text.asm
bufp    RMB 2
shmul   RMB 1
solid   RMB 1
figw    RMB 2
maskw   RMB 2
postx   RMB 1
height  RMB 1
cnt     RMB 1
dx      RMB 2
dest    RMB 2           ; for dec
powp    RMB 2

pg      RMB 1           ; for lcd.asm and show.asm
xs      RMB 1
n       RMB 1
chip    RMB 1
col     RMB 1
part    RMB 1
ctl     RMB 1
rowp    RMB 2
colno   RMB 1
first   RMB 1
firstp  RMB 2

        INCLUDE "../lib/sound.asm"
        INCLUDE "../lib/lcd.asm"

start   JSR sndinit
        CLR hits
        CLR held
        LDX #buf-STRIDE         ; an empty picture on an empty LCD
st_1    CLR 0,X
        INX
        CPX #copy
        BNE st_1
        CLR pg
st_2    CLR xs
        LDAA #120
        STAA n
        LDX #buf
        JSR sp_1
        INC pg
        LDAA pg
        CMPA #4
        BNE st_2
        JSR makecopy
        LDD #0
        STD best
        STD score
        STAA frames
        STAA nodraw
        LDD FRC
        ORAB #1
        STD seed
        JSR title
        LDD clock
        STD turnt
        BRA loop

; The instructions that copy the view from bg to buf, for each column
; LDD 1,X; STAA; STAB; LDD 3,X; STAA; STAB to the four rows.
makecopy LDD #buf+2
        STD dest
        LDX #copy
        LDAA #VIEW
        STAA cntr
        LDAA #1
mk_1    STAA tmp                ; the offset
        LDAB #$EC
        STAB 0,X
        STAA 1,X
        ADDA #2
        STAB 8,X
        STAA 9,X
        LDAA #$B7
        STAA 2,X
        STAA 10,X
        LDAA #$F7
        STAA 5,X
        STAA 13,X
        LDD dest
        STD 3,X
        ADDD #STRIDE
        STD 6,X
        ADDD #STRIDE
        STD 11,X
        ADDD #STRIDE
        STD 14,X
        LDD dest
        ADDD #1
        STD dest
        LDAB #16
        ABX
        LDAA tmp
        ADDA #BGCOL
        CMPA #1+40*BGCOL
        BNE mk_2
        LDD #$C6F0              ; LDAB #40*BGCOL; ABX
        STD 0,X
        LDAA #$3A
        STAA 2,X
        INX
        INX
        INX
        LDAA #1
mk_2    DEC cntr
        BNE mk_1
        LDAA #$39               ; RTS
        STAA 0,X
        RTS

; ------------------------------------------------------------ the pictures
loop    INC frames
        JSR play
        JSR camera
        LDAA nodraw             ; behind: this picture is not shown
        BEQ background
        CLR nodraw
        BRA wait
background LDX #bg
        JSR copy
        JSR figs
        LDAA msg
        BEQ lo_0
        DECA
        BEQ lo_00
        STAA msg                ; a new one: make its picture
        LDX #line
        STX sprp
        LDX #letters
        JSR puttext
lo_00   LDX #letters
        STX sprp
        LDX #buf+2
        LDAA #44
        STAA cnt
lo_01   STX bufp
        LDX sprp
        LDD 0,X
        INX
        INX
        STX sprp
        LDX bufp
        STD 0,X
        INX
        INX
        DEC cnt
        BNE lo_01
lo_0    JSR show
        JSR panel
wait    JSR getkeys
        LDAA newk
        BITA #K_QUIT
        BNE quit
        ORAA taps
        STAA taps
        LDD clock
        SUBD turnt
        SUBD #PERIOD
        BMI wait
        SUBD #PERIOD            ; a whole picture late: do not catch up
        BMI lo_1
        LDD clock
        STD turnt
        JMP loop
lo_1    LDD turnt
        ADDD #PERIOD
        STD turnt
        LDD clock
        SUBD turnt
        SUBD #10                ; more than 4 ms late?
        BMI lo_2
        INC nodraw
lo_2    JMP loop
quit    RTS
nodraw  RMB 1
taps    RMB 1                   ; keys that went down since the last picture

; ------------------------------------------------------------- the game
; What the state asks for.
play    LDAA taps
        STAA newk
        CLR taps
        LDAA state
        CMPA #PLAY
        BNE pl_1
        LDAA newk
        BITA #K_PAUSE
        BEQ pl_0
        LDAB paused
        EORB #1
        STAB paused
        CLR msg
        TSTB
        BEQ pl_0
        LDX #m_pause
        JSR message
pl_0    LDAB paused
        BEQ pl_00
        BITA #K_GO
        BEQ pl_look
        CLR paused
        CLR msg
        RTS
pl_look LDAB aim                ; A and Z show the rest of the board
        LDAA keys
        BITA #K_UP
        BEQ pl_l1
        SUBB #2
        BCC pl_l1
        CLRB
pl_l1   BITA #K_DOWN
        BEQ pl_l2
        ADDB #2
        CMPB #LOWEST
        BLS pl_l2
        LDAB #LOWEST
pl_l2   STAB aim
        RTS
pl_00   BITA #K_COLOR
        BEQ pl_go
        JMP die
pl_go   JSR second
        JSR walk
        JSR moveblocks
        JSR moverobots
        JSR moveheart
        JSR touch
        JMP follow

pl_1    CMPA #TITLE
        BNE pl_2
        JMP pl_title
pl_2    CMPA #READY
        BNE pl_3
        LDAA newk
        ORAA keys
        ANDA #K_UP+K_DOWN+K_LEFT+K_RIGHT+K_GO
        BEQ pl_r1
        CLR pan                 ; seen enough
pl_r1   LDAA pan
        BEQ pl_r3
        LDAA off                ; down to the end first
        CMPA aim
        BNE pl_ret
        CLR pan
pl_r3   JSR follow
        LDAA off
        CMPA aim
        BNE pl_ret
        LDAA #PLAY
        STAA state
        CLR msg
pl_ret  RTS
pl_3    LDAB timer
        BEQ pl_4
        DEC timer
        CMPA #DEAD
        BNE pl_ret
        JSR moverobots
        JMP follow
pl_4    CMPA #OVER
        BEQ pl_new
        CMPA #DEAD
        BEQ pl_dead
        LDAA sheet              ; CLEARED
        INCA
        CMPA #100
        BNE pl_5
        LDAA #1
pl_5    STAA sheet
        DECA
        ANDA #3                 ; another one after every four sheets
        BNE pl_6
        LDAA lives
        CMPA #9
        BEQ pl_6
        INC lives
pl_6    JMP newsheet
pl_new  JMP title
pl_dead LDAA lives
        BEQ pl_end
        DEC lives
        BEQ pl_end
        JSR setsheet            ; the same sheet from the start
        LDAA #PLAY
        STAA state
        RTS
pl_end  LDD score
        SUBD best
        BLS pl_e1
        LDD score
        STD best
pl_e1   LDAA #OVER
        LDAB #100
        STD state
        LDX #m_over
        JSR message
        LDX #s_over
        JMP sound

; The board, with the robots walking about.
pl_title JSR second
        JSR moverobots
        LDAA frames
        ANDA #127
        BNE pl_t1
        LDAA aim                ; up and down
        EORA #LOWEST
        STAA aim
pl_t1   LDAA frames
        ANDA #63
        BNE pl_t2
        LDX #m_title
        LDAA frames
        BITA #64
        BEQ pl_t3
        LDX #m_score
        JSR message
        LDX #line+4
        LDD score
        JSR dec5
        LDX #line+16
        LDD best
        JSR dec5
        BRA pl_t2
pl_t3   JSR message
pl_t2   LDAA newk
        BITA #K_GO
        BNE newgame
        RTS

title   CLR paused
        LDAA #1
        STAA sheet
        CLR lives
        JSR setsheet
        LDAA #TITLE
        STAA state
        STAA aim
        STAA frames
        LDX #floor              ; nobody there yet
        LDAB pcell
        ABX
        CLR OBJ,X
        LDX #m_title
        JMP message

newgame LDD #0
        STD score
        LDD #$0301
        STAA lives
        STAB sheet
newsheet BSR setsheet
        LDX #m_sheet
        JSR message
        LDX #line+6
        LDAB sheet
        CLRA
        JSR dec2
        LDX #line+12
        LDAA lives
        ADDA #'0'
        STAA 0,X
        LDAA #READY
        STAA state
        CLR off
        LDAA #LOWEST
        STAA aim
        STAA pan
        JSR redraw
        LDX #s_start
        JMP sound

; ------------------------------------------------------ a board from the list
setsheet CLR msg
        LDX #floor              ; solid all around
        CLRB
ss_1    CLR 0,X
        LDAA #SOLID
        STAA OBJ,X
        INX
        INCB
        CMPB #CELLS
        BNE ss_1
        LDX #power
ss_z    CLR 0,X                 ; also quiet, the robots and the blocks that move
        INX
        CPX #rob
        BNE ss_z
        LDAB sheet
        DECB
        ANDB #SHEETS-1
        LDAA #BOARDLEN
        MUL
        ADDD #boards
        STD patp
        LDX #floor+13
        STX dstp
        LDAA #11
        STAA row
        CLR way                 ; which half of the byte
ss_2    LDAA #11
        STAA column1
ss_3    LDX patp
        LDAA 0,X
        COM way
        BNE ss_4
        INX                     ; the lower half, and on
        STX patp
        ASLA
        ASLA
        ASLA
        ASLA
ss_4    LSRA
        LSRA
        LSRA
        LSRA
        LDX dstp
        CMPA #5
        BCS ss_5
        SUBA #5
        TAB                     ; a block
        LDX #kinds
        ABX
        LDAB 0,X
        CLRA
        BRA ss_6
ss_5    CLRB
ss_6    LDX dstp
        STAA 0,X
        STAB OBJ,X
        INX
        STX dstp
        DEC column1
        BNE ss_3
        INX                     ; the solid one between the rows
        STX dstp
        DEC row
        BNE ss_2
        LDX patp                ; half of the last byte is not used
        INX
        LDAA 0,X                ; the player
        INX
        STX patp
        STAA pcell
        JSR place
        LDAA ux
        STAA px
        LDAA uy
        STAA py
        LDAA #PLAYER
        LDX cellp
        STAA OBJ,X
        CLRB
ss_7    PSHB                    ; the fruit
        LDX patp
        LDAA 0,X
        INX
        STX patp
        LDX #fcells
        ABX
        STAA 0,X
        BSR place
        PULB
        TBA
        ADDA #FRUIT
        STAA OBJ,X
        INCB
        CMPB #4
        BNE ss_7
        LDX #robots
        STX rob
        LDX #traits
        STX dstp
ss_8    LDX patp                ; the robots
        LDAA 0,X
        INX
        STX patp
        LDX rob
        STAA RCELL,X
        BSR place
        LDAA #ROBOT
        STAA OBJ,X
        LDX dstp
        LDD 0,X
        INX
        INX
        STX dstp
        LDX rob
        STD RTURN,X
        LDAA #3
        STAA RDIR,X
        STAA RON,X
        LDD ux
        STD RX,X
        LDAB #RLEN
        ABX
        STX rob
        CPX #robots+4*RLEN
        BNE ss_8
        LDAA #4                 ; the hearts
        STAA cntr
ss_9    LDX patp
        LDAB 0,X
        INX
        STX patp
        TSTB
        BEQ ss_10
        LDX #floor
        ABX
        OIM #HEART,OBJ,X
ss_10   DEC cntr
        BNE ss_9
        JMP ss_11
; ux, uy: the place of square A; X and cellp: it
place   TAB
        LDX #floor
        ABX
        STX cellp
        SUBA #13
        CLRB
pc_1    CMPA #12
        BCS pc_2
        SUBA #12
        ADDB #16
        BRA pc_1
pc_2    STAB uy
        ASLA
        ASLA
        ASLA
        ASLA
        STAA ux
        RTS
kinds   FCB BLOCK+1,BLOCK+2,BLOCK+3,BLOCK+4,BLOCK+5,BLOCK+6,METAL,SOLID
traits  FCB 1,4, 3,4, 1,5, 3,5  ; the robots' RTURN and RTYPE

ss_11   LDAA #6
        LDAB sheet
        CMPB #SHEETS+1
        BCS ss_12
        LDAA #4                 ; the second time around
ss_12   STAA quiet
        LDAA #SECOND
        STAA secs
        LDAA #4
        STAA fruits
        LDAA #1
        STAA worth
        LDAA #3
        STAA pface
        LDAA #255
        STAA tapped
        LDAA #13
        STAA scanc
        CLR hsecs
        CLR pcnt
        CLR qon
        CLR btime
        CLR pan
        CLR taps
        JSR follow
        LDAA aim
        STAA off
        JMP redraw

second  DEC secs
        BNE se_ret
        LDAA #SECOND
        STAA secs
        LDAA power
        BEQ se_1
        DEC power
se_1    LDAA hsecs
        BEQ se_2
        DEC hsecs
se_2    LDAA quiet
        BEQ se_ret
        DEC quiet
se_ret  RTS

; ------------------------------------------------------------- the player
; The direction asked for: the key that went down last, if it is still down.
dirkeys FCB K_UP,K_RIGHT,K_LEFT,K_DOWN
ask     LDX #dirkeys
        LDAB #3
        ABX
as_1    LDAA newk
        ANDA 0,X
        BNE as_new
        DEX
        DECB
        BPL as_1
        BRA as_2
as_new  STAB tapped
        STAB want
        RTS
as_2    LDAB want
        CMPB #4
        BCC as_3
        LDX #dirkeys
        ABX
        LDAA keys
        ANDA 0,X
        BNE as_ret
as_3    LDX #dirkeys+3          ; another one that is down
        LDAB #3
as_4    LDAA keys
        ANDA 0,X
        BNE as_5
        DEX
        DECB
        BPL as_4
as_5    STAB want
as_ret  RTS

walk    BSR ask
        LDAA btime              ; the block that breaks
        BEQ wa_0
        DEC btime
        BNE wa_0
        LDAA bcell
        JSR free
wa_0    LDAA pcnt
        BEQ wa_1
        JMP wa_step
wa_1    LDAA qon                ; standing still: the pushed block has arrived
        BEQ wa_2
        CLR qon
        LDAA qcell
        LDAB qkind
        JSR putobj
wa_2    LDAA keys
        ORAA newk
        BITA #K_GO
        BEQ wa_3
        LDAA btime
        BNE wa_3
        LDAA pface
        JSR ahead
        LDAA OBJ,X              ; break what is in front
        BPL wa_3
        ANDA #$0F
        CMPA #8
        BCC wa_3
        JSR freeheart
        LDAA #BUSY
        STAA OBJ,X
        LDAA tmp
        STAA bcell
        JSR drawcell
        LDD ux
        STD bx
        LDAA #5
        STAA btime
        LDD #1
        JSR points
        LDX #s_break
        JSR sound
wa_3    LDAB want
        CMPB #4
        BCS wa_30
        LDAB tapped             ; a short press while he was on his way
        STAB want
wa_30   LDAA #255
        STAA tapped
        LDAA pcell              ; does the floor move?
        LDX #floor
        TAB
        ABX
        LDAA 0,X
        ANDA #7
        BEQ wa_4
        DECA
        STAA way
        LDAA want
        EORA #3
        CMPA way
        BEQ wa_look             ; he walks against it
        LDAA way
        JSR ahead
        LDAA OBJ,X
        BITA #$80+FRUIT
        BNE wa_4
        LDAB #4
        BRA wa_go
wa_4    LDAA want
        CMPA #4
        BCC wa_ret
        STAA way
        JSR ahead
        LDAA OBJ,X
        BMI wa_push
        BITA #FRUIT
        BEQ wa_free
        JSR collect
wa_free LDAB #2
wa_go   STAB pstep              ; X: the square
        LDAA #PLAYER
        STAA OBJ,X
        LDAA way
        STAA pdir
        LDAA #16
        STAA pcnt
        BSR wa_look
        BRA wa_step
wa_look LDAA want
        CMPA #4
        BCC wa_ret
        STAA pface
wa_ret  RTS
wa_push STAA qkind
        ANDA #7
        CMPA #6
        BCC wa_look
        LDAA tmp                ; the square behind it
        PSHA
        PSHX
        LDAB way
        JSR ahead2
        LDAA OBJ,X
        BNE wa_no
        LDAA #BUSY
        STAA OBJ,X
        LDAA tmp
        STAA qcell
        PULX
        PULA
        STAA tmp
        LDAA qkind
        JSR freeheart
        ANDA #$8F
        STAA qkind
        PSHX
        LDAA #PLAYER
        STAA OBJ,X
        LDAA tmp
        JSR drawcell            ; the floor under it
        LDD ux
        STD qx
        INC qon
        LDX #s_push
        JSR sound
        PULX
        BRA wa_free
wa_no   PULX
        PULA
        BRA wa_look

wa_step LDAA pcnt
        SUBA pstep
        STAA pcnt
        CMPA #8
        BNE wa_s1
        LDX #floor              ; half way: on the next square
        LDAB pcell
        ABX
        LDAA OBJ,X
        CMPA #PLAYER
        BNE wa_s0
        CLR OBJ,X
wa_s0   LDAA pcell
        LDAB pdir
        BSR step
        STAA pcell
wa_s1   LDX #px
        LDAA pdir
        LDAB pstep
        BSR shove
        LDAA qon
        BNE far_1
        JMP wa_ret
far_1
        LDX #qx
        LDAA pdir
        LDAB pstep
; The place at X, B half dots in direction A.
shove   TSTA
        BEQ sv_up
        DECA
        BEQ sv_right
        DECA
        BEQ sv_left
        ADDB 1,X
        STAB 1,X
        RTS
sv_up   NEGB
        ADDB 1,X
        STAB 1,X
        RTS
sv_left NEGB
sv_right ADDB 0,X
        STAB 0,X
        RTS

; The square next to the player in direction A: X, its number in tmp.
ahead   TAB
        LDAA pcell
; The same for square A, direction B.
ahead2  BSR step
        STAA tmp
        TAB
        LDX #floor
        ABX
        RTS
; The number of the square next to A in direction B.
step    LDX #steps
        ABX
        ADDA 0,X
        RTS
steps   FCB 244,1,255,12

; An empty square A; what stands on it, B.
free    CLRB
putobj  STAB kind
        TAB
        LDX #floor
        ABX
        LDAB kind
        STAB OBJ,X
        JMP drawcell

; X, tmp: the fruit's square, A what is there. Leaves them.
collect PSHX
        ANDA #3
        TAB
        LDX #fcells
        ABX
        CLR 0,X
        ADDB #2                 ; 100, 150, 200 or 250, times its number
        LDAA #5
        MUL
        LDAA worth
        MUL
        JSR points
        INC worth
        LDX #s_fruit
        JSR sound
        PULX
        PSHX
        CLR OBJ,X
        LDAA tmp
        JSR drawcell
        PULX
        DEC fruits
        BNE co_ret
        PSHX
        LDAA #CLEARED
        LDAB #60
        STD state
        LDX #m_done
        LDAA sheet
        ANDA #SHEETS-1
        BNE co_1
        LDX #m_all
co_1    JSR message
        LDX #s_done
        JSR sound
        PULX
co_ret  RTS

points  ADDD score
        BCC po_1
        LDD #65535
po_1    STD score
        RTS

die     CLR msg
        LDAA #DEAD
        LDAB #45
        STD state
        LDX #s_die
        JMP sound

; ------------------------------------------- blocks that move by themselves
moveblocks LDX #movers
mb_1    LDAA MT,X
        BEQ mb_next
        STX rob
        LDAB #MX
        ABX
        LDAA MDIR-MX,X
        LDAB #4
        JSR shove
        LDX rob
        DEC MT,X
        BNE mb_next
        LDAA MDIR,X             ; there: the square it left is free
        EORA #3
        TAB
        LDAA MCELL,X
        JSR step
        LDX #floor
        TAB
        ABX
        CLR OBJ,X
        LDX rob
        LDAA MCELL,X
        LDAB MKIND,X
        JSR putobj
        LDX rob
mb_next LDAB #MLEN
        ABX
        CPX #movers+NMOVERS*MLEN
        BNE mb_1
        LDAA #33                ; and a quarter of the board: who else?
        STAA cntr
mb_2    LDAB scanc
        INCB
        CMPB #CELLS-12
        BNE mb_3
        LDAB #13
mb_3    STAB scanc
        LDX #floor
        ABX
        LDAA OBJ,X
        BPL mb_4
        CMPA #SOLID
        BEQ mb_4
        ANDA #$0F
        CMPA #$0F
        BEQ mb_4
        ANDA #7
        CMPA #5
        BCS mb_try
        LDAB 0,X                ; not by itself
        ANDB #7
        BNE mb_try
mb_4    DEC cntr
        BNE mb_2
        RTS
mb_try  DECA
        STAA way                ; its own direction, 4 and more: none
        LDAB 0,X
        ANDB #7
        BEQ mb_own
        DECB
        TBA                     ; the floor's
        EORA #3
        CMPA way
        BEQ mb_4
        LDAA scanc
        PSHB
        JSR ahead2
        PULB
        LDAA OBJ,X
        BEQ mb_go
mb_own  LDAB way
        CMPB #4
        BCC mb_4
        LDAA scanc
        PSHB
        JSR ahead2
        PULB
        LDAA OBJ,X
        BNE mb_4
mb_go   STAB way                ; tmp: where to
        PSHX
        LDX #movers
mb_5    LDAA MT,X
        BEQ mb_6
        LDAB #MLEN
        ABX
        CPX #movers+NMOVERS*MLEN
        BNE mb_5
        PULX                    ; no room: later
        BRA mb_4
mb_6    STX rob
        LDAA #4
        STAA MT,X
        LDAA tmp
        STAA MCELL,X
        LDAA way
        STAA MDIR,X
        PULX
        LDAA #BUSY
        STAA OBJ,X
        LDX #floor
        LDAB scanc
        ABX
        LDAA OBJ,X
        LDAB #BUSY
        STAB OBJ,X
        LDX rob
        STAA MKIND,X
        LDAA scanc
        JSR drawcell
        LDX rob
        LDD ux
        STD MX,X
        JMP mb_4

; ------------------------------------------------------------- the robots
moverobots LDX #robots
mr_1    STX rob
        LDAA RON,X
        BEQ mr_next
        LDAA quiet
        CMPA #4
        BCC mr_next
        LDAA RCNT,X
        BNE mr_step
        JSR think
        LDX rob
        LDAA RCNT,X
        BEQ mr_next
mr_step DECA
        STAA RCNT,X
        CMPA #8
        BNE mr_2
        LDAA RCELL,X            ; half way
        LDAB RDIR,X
        JSR step
        PSHA
        LDX rob
        LDAB RCELL,X
        LDX #floor
        ABX
        LDAA OBJ,X
        CMPA #ROBOT
        BNE mr_3
        CLR OBJ,X
mr_3    PULA
        LDX rob
        STAA RCELL,X
mr_2    LDAA RDIR,X
        LDAB #1
        INX
        JSR shove
mr_next LDX rob
        LDAB #RLEN
        ABX
        CPX #robots+4*RLEN
        BNE mr_1
        RTS

; A robot on a square: where to? It has a list of ways to find out, the first
; one depends on its kind, and takes the first that leads somewhere.
think   LDAA RBOX,X
        BEQ th_1
        JSR random
        ANDA #15
        CMPA #12
        BCC th_1
        ANDA #3
        LDX rob
        STAA RDIR,X
th_1    LDX rob
        LDAB RTYPE,X
        LDAA state              ; the title: just walk about
        BEQ th_2
        LDAA quiet
        BEQ th_3
th_2    LDAB #7
th_3    LDAA power
        BEQ th_4
        LDAB #8
th_4    STAB tries
th_5    LDAB tries
        ASLB
        LDX #thoughts
        ABX
        LDX 0,X
        JSR 0,X
        BCC th_go
        DEC tries
        BPL th_5
        LDX rob                 ; nowhere to go
        LDAA RBOX,X
        BNE th_ret
        LDAB #3
th_6    PSHB                    ; boxed in, or are the others in its way?
        LDX rob
        LDAA RCELL,X
        JSR ahead2
        PULB
        LDAA OBJ,X
        BMI th_7
        BITA #FRUIT
        BNE th_8
        LDAA 0,X
        ANDA #7
        BNE th_8
        RTS
th_7    CMPA #BUSY
        BEQ th_ret
th_8    DECB
        BPL th_6
        LDX rob
        LDAA #1
        STAA RBOX,X
        LDAA state
        CMPA #PLAY
        BNE th_ret
        LDD #150
        JSR points
        LDX #s_boxed
        JMP sound
th_go   LDX rob                 ; way: the direction, tmp the square
        CLR RBOX,X
        LDAA way
        STAA RDIR,X
        LDAA #16
        STAA RCNT,X
        LDAB tmp
        LDX #floor
        ABX
        LDAA OBJ,X              ; not over the player's mark: he has to be found
        BNE th_ret
        LDAA #ROBOT
        STAA OBJ,X
th_ret  RTS

thoughts FDB t_last,t_turn,t_turn,t_side,t_hunt,t_new,t_any,t_walk,t_flee
t_flee  BSR toward
        EORA #3
        BRA noback
t_hunt  BSR toward
        BRA noback
t_walk  JSR random
        ANDA #3
noback  STAA way                ; any direction but back
        LDX rob
        LDAB RDIR,X
        EORB #3
        CMPB way
        BNE test
        SEC
        RTS
t_any   JSR random
        ANDA #3
        BRA test
t_new   LDX rob                 ; straight on, on squares nobody has been before
        LDAB RCELL,X
        LDX #floor
        ABX
        LDAA 0,X
        BPL tn_1
        SEC
        RTS
tn_1    ORAA #$80
        STAA 0,X
        LDX rob
        LDAA RDIR,X
        BRA test
t_side  LDX rob
        LDAA RDIR,X
        EORA #3
        BRA turned
t_turn  LDX rob
        LDAA RDIR,X
turned  ADDA RTURN,X
        ANDA #3
        STAA RDIR,X
        BRA test
t_last  LDX rob
        LDAA RDIR,X
        ADDA RTURN,X
        ANDA #3
; Can the robot go there, in direction A? C clear: yes, and way and tmp are set.
test    STAA way
        TAB
        LDX rob
        LDAA RCELL,X
        JSR ahead2
        LDAA OBJ,X
        BITA #$80+FRUIT
        BNE te_no
        CMPA #ROBOT
        BEQ te_no
        LDAA 0,X
        ANDA #7
        BNE te_no
        CLC
        RTS
te_no   SEC
        RTS

; The direction from the robot to the player: A. By chance the one or the other.
toward  LDX rob
        LDD RX,X
        STD ux
; The same from ux, uy.
towards JSR random
        BITA #$10
        BEQ to_x
        BSR to_y1
        BNE to_ret2
        BSR to_x1
to_ret2 TBA
        RTS
to_x    BSR to_x1
        BNE to_ret2
        BSR to_y1
        TBA
        RTS
to_x1   LDAB #1                 ; Z set: neither
        LDAA px
        SUBA ux
        BEQ to_ret
        BCC to_nz
        INCB
to_nz   TSTB
to_ret  RTS
to_y1   LDAB #3
        LDAA py
        SUBA uy
        BEQ to_ret
        BCC to_nz
        CLRB
        TSTA
        RTS

; --------------------------------------------------------------- the heart
; X, tmp: a square with a block, A what is there. If there is a heart in it, it
; gets out, unless there is one already. Leaves them.
freeheart PSHA
        PSHX
        LDAA OBJ,X
        BITA #HEART
        BEQ fh_ret
        LDAA hsecs
        ORAA power
        BNE fh_ret
        LDAA tmp
        PSHA
        JSR place
        LDD ux
        STD hx
        LSRA
        LSRA
        LSRA
        LSRA
        LSRB
        LSRB
        LSRB
        LSRB
        STD hcol
        LDAA #25
        STAA hsecs
        LDAA #SECOND
        STAA secs
        CLR hcnt
        CLR quiet
        PULA
        STAA tmp
        LDX #s_heart
        JSR sound
fh_ret  PULX
        PULA
        RTS

; It flies over everything, away from the player.
moveheart LDAA hsecs
        BNE mh_0
        RTS
mh_0    LDAA hcnt
        BNE mh_step
        LDAA hsecs
        CMPA #4
        BCC far_2            ; at the end it waits
        JMP mh_touch
far_2
        LDD hx
        STD ux
        JSR towards
        EORA #3
mh_1    STAA hdir
        LDAB hcol
        STAB column1
        LDAB hrow
        STAB row
        PSHA                    ; the next square
        TSTA
        BNE mh_2
        DEC row
mh_2    DECA
        BNE mh_3
        INC column1
mh_3    DECA
        BNE mh_4
        DEC column1
mh_4    DECA
        BNE mh_5
        INC row
mh_5    PULA
        LDAB column1
        CMPB #11
        BCC mh_other
        LDAB row
        CMPB #11
        BCS mh_6
mh_other JSR random             ; not off the board
        ANDA #3
        BRA mh_1
mh_6    LDAA column1
        STD hcol
        LDAA #16
        STAA hcnt
        LDAA #2
        LDAB hsecs
        CMPB #24
        BCS mh_7
        LDAA #4                 ; the first second: fast
mh_7    STAA hstep
mh_step LDAB hstep
        CMPB #4
        BEQ mh_8
        LDAB frames             ; one and a half on average
        ANDB #1
        INCB
mh_8    CMPB hcnt
        BLS mh_9
        LDAB hcnt
mh_9    LDAA hcnt
        SBA
        STAA hcnt
        LDAA hdir
        LDX #hx
        JSR shove
mh_touch LDAA hsecs
        CMPA #25
        BCC mh_ret
        LDD hx
        BSR near
        BCC mh_ret
        CLR hsecs
        LDAA #12
        STAA power
        LDAA #SECOND
        STAA secs
        LDD #25
        JSR points
        LDX #s_power
        JMP sound
mh_ret  RTS

; C set: the player is within half a square of place D.
near    SUBA px
        BCC ne_1
        NEGA
ne_1    CMPA #8
        BCC ne_no
        SUBB py
        BCC ne_2
        NEGB
ne_2    CMPB #8
        RTS
ne_no   CLC
        RTS

; Robots that touch the player.
touch   LDX #robots
tu_1    STX rob
        LDAA RON,X
        BEQ tu_next
        LDD RX,X
        BSR near
        BCC tu_next
        LDAA power
        BNE tu_eat
        LDAA state
        CMPA #PLAY
        BNE tu_ret
        JMP die
tu_eat  LDX rob
        CLR RON,X
        LDAA RCELL,X
        PSHA
        BSR unmark
        PULA
        LDX rob
        LDAB RDIR,X
        JSR step
        BSR unmark
        LDD #50
        JSR points
        LDX #s_eat
        JSR sound
tu_next LDX rob
        LDAB #RLEN
        ABX
        CPX #robots+4*RLEN
        BNE tu_1
tu_ret  RTS
unmark  TAB
        LDX #floor
        ABX
        LDAA OBJ,X
        CMPA #ROBOT
        BNE un_ret
        CLR OBJ,X
un_ret  RTS

; --------------------------------------------------------------- the view
follow  LDAA py                 ; the player in the middle
        LSRA
        SUBA #11
        BCC fo_1
        CLRA
fo_1    CMPA #LOWEST
        BLS fo_2
        LDAA #LOWEST
fo_2    STAA aim
        RTS

camera  LDAA #2                 ; at most two dots
        STAA tries
ca_1    LDAA off
        CMPA aim
        BEQ ca_ret
        BCS ca_down
        JSR up
        BRA ca_2
ca_down BSR down
ca_2    DEC tries
        BNE ca_1
ca_ret  RTS

; One dot down. The row of squares that begins below the view is fetched first.
down    LDAA off
        ADDA #31
        BITA #7
        BNE do_1
        LSRA
        LSRA
        LSRA
        LDX #bg+BGCOL+5
        JSR fetch
do_1    INC off
        LDX #bg+BGCOL
        LDAA #11
do_2    LSR 5,X
        ROR 4,X
        ROR 3,X
        ROR 2,X
        ROR 1,X
        ROR 0,X
        LSR 11,X
        ROR 10,X
        ROR 9,X
        ROR 8,X
        ROR 7,X
        ROR 6,X
        LSR 17,X
        ROR 16,X
        ROR 15,X
        ROR 14,X
        ROR 13,X
        ROR 12,X
        LSR 23,X
        ROR 22,X
        ROR 21,X
        ROR 20,X
        ROR 19,X
        ROR 18,X
        LSR 29,X
        ROR 28,X
        ROR 27,X
        ROR 26,X
        ROR 25,X
        ROR 24,X
        LSR 35,X
        ROR 34,X
        ROR 33,X
        ROR 32,X
        ROR 31,X
        ROR 30,X
        LSR 41,X
        ROR 40,X
        ROR 39,X
        ROR 38,X
        ROR 37,X
        ROR 36,X
        LSR 47,X
        ROR 46,X
        ROR 45,X
        ROR 44,X
        ROR 43,X
        ROR 42,X
        LDAB #48
        ABX
        DECA
        BNE do_2
        RTS

up      LDAA off
        SUBA #2
        ANDA #7
        CMPA #7
        BNE up_1
        LDAA off
        SUBA #2
        ASRA
        ASRA
        ASRA
        LDX #bg+BGCOL
        BSR fetch
up_1    DEC off
        LDX #bg+BGCOL
        LDAA #11
up_2    ASL 0,X
        ROL 1,X
        ROL 2,X
        ROL 3,X
        ROL 4,X
        ROL 5,X
        ASL 6,X
        ROL 7,X
        ROL 8,X
        ROL 9,X
        ROL 10,X
        ROL 11,X
        ASL 12,X
        ROL 13,X
        ROL 14,X
        ROL 15,X
        ROL 16,X
        ROL 17,X
        ASL 18,X
        ROL 19,X
        ROL 20,X
        ROL 21,X
        ROL 22,X
        ROL 23,X
        ASL 24,X
        ROL 25,X
        ROL 26,X
        ROL 27,X
        ROL 28,X
        ROL 29,X
        ASL 30,X
        ROL 31,X
        ROL 32,X
        ROL 33,X
        ROL 34,X
        ROL 35,X
        ASL 36,X
        ROL 37,X
        ROL 38,X
        ROL 39,X
        ROL 40,X
        ROL 41,X
        ASL 42,X
        ROL 43,X
        ROL 44,X
        ROL 45,X
        ROL 46,X
        ROL 47,X
        LDAB #48
        ABX
        DECA
        BNE up_2
        RTS

; Row A of squares, into the bytes at X, BGCOL apart. -1 and 11: the lines
; above and below the board.
fetch   STX dstp
        CMPA #11
        BCC fe_line
        LDAB #12
        MUL
        ADDD #floor+13
        STD cellp
        LDAA #11
        STAA cnt
fe_1    LDX cellp
        BSR pattern
        STX patp
        LDX cellp
        INX
        STX cellp
        LDX patp
        LDD 0,X                 ; its eight columns
        LDX dstp
        STAA 0,X
        STAB BGCOL,X
        LDX patp
        LDD 2,X
        LDX dstp
        STAA 2*BGCOL,X
        STAB 3*BGCOL,X
        LDX patp
        LDD 4,X
        LDX dstp
        STAA 4*BGCOL,X
        STAB 5*BGCOL,X
        LDX patp
        LDD 6,X
        LDX dstp
        STAA 6*BGCOL,X
        STAB 7*BGCOL,X
        LDAB #8*BGCOL
        ABX
        STX dstp
        DEC cnt
        BNE fe_1
        RTS
fe_line LDAA #88
        STAA cnt
        LDAA #255
fe_2    STAA 0,X
        LDAB #BGCOL
        ABX
        DEC cnt
        BNE fe_2
        RTS

; The picture for the square at X: its address in X.
pattern LDAA OBJ,X
        BMI pa_blk
        BITA #FRUIT
        BNE pa_frt
pa_flr  LDAB 0,X
        ANDB #7
        BRA pa_at
pa_frt  ANDA #3
        ADDA #T_FRUIT
        TAB
        BRA pa_at
pa_blk  ANDA #$0F
        CMPA #$0F
        BEQ pa_flr
        ADDA #4
        TAB
pa_at   ASLB
        ASLB
        ASLB
        LDX #tiles
        ABX
        RTS

; Square A into bg, as far as it is near the view. Sets ux and uy.
drawcell JSR place
        LDAA ux
        CMPA #11*16             ; the solid ones beside the board
        BCC dr_no
        LDAA uy
        LSRA
        INCA
        SUBA off
        ADDA #8                 ; rows below the top of bg
        BMI dr_no
        BEQ dr_no
        CMPA #40
        BCS dr_yes
dr_no   RTS
dr_yes  TAB
        ANDB #7
        LDX #bits
        ABX
        LDAB 0,X
        STAB shmul
        LSRA
        LSRA
        LSRA
        PSHA
        LDX cellp
        BSR pattern
        STX patp
        LDAA ux                 ; eight dots and a line on: 3*ux+BGCOL
        LDAB #3
        MUL
        ADDD #bg+BGCOL
        STD dstp
        PULA
        TAB
        CLRA
        ADDD dstp
        STD dstp
        LDAA #255
        LDAB shmul
        MUL
        COMA
        COMB
        STD masks
        LDAA #8
        STAA cnt
dr_1    LDX patp
        LDAA 0,X
        INX
        STX patp
        LDAB shmul
        MUL
        STD figw
        LDX dstp
        LDAA 0,X
        ANDA masks+1
        ORAA figw+1
        STAA 0,X
        LDAA 1,X
        ANDA masks
        ORAA figw
        STAA 1,X
        LDAB #BGCOL
        ABX
        STX dstp
        DEC cnt
        BNE dr_1
dr_ret  RTS

; All of bg.
redraw  LDX #bg
        BSR sideline
        LDX #bg+(VIEW-1)*BGCOL
        BSR sideline
        LDX #bg+BGCOL
        LDAA #88
        STAA cnt
re_2    CLR 0,X
        LDD #0
        STD 2,X
        STD 4,X
        LDAB off                ; the lines above and below the board
        BNE re_3
        INCA
re_3    STAA 1,X
        CMPB #LOWEST
        BNE re_4
        LDAA #$80
        STAA 4,X
re_4    LDAB #BGCOL
        ABX
        DEC cnt
        BNE re_2
        LDAA #13
re_6    PSHA
        JSR drawcell
        PULA
        INCA
        CMPA #CELLS-12
        BNE re_6
        RTS
sideline LDAB #BGCOL
        LDAA #255
sl_1    STAA 0,X
        INX
        DECB
        BNE sl_1
        RTS

; ------------------------------------------------------------- the figures
figs    LDAA qon
        BEQ fi_1
        LDD qx
        STD ux
        LDAA qkind
        JSR putblock
fi_1    LDX #movers
fi_2    STX rob
        LDAA MT,X
        BEQ fi_3
        LDD MX,X
        STD ux
        LDAA MKIND,X
        BSR putblock
fi_3    LDX rob
        LDAB #MLEN
        ABX
        CPX #movers+NMOVERS*MLEN
        BNE fi_2
        LDAA btime
        BEQ fi_4
        LDD bx
        STD ux
        LDAB #F_PUFF1
        LDAA btime
        CMPA #3
        BCC fi_30
        INCB
fi_30   JSR putfig
fi_4    LDX #robots
fi_5    STX rob
        LDAA RON,X
        BEQ fi_7
        LDD RX,X
        STD ux
        LDAA power
        BEQ fi_50
        LDAB #F_SCARED1
        CMPA #4                 ; nearly over: it flashes
        BCC fi_6
        LDAA frames
        BITA #4
        BNE fi_6
fi_50   LDAB #F_ROBOT1
        LDAA RTYPE,X
        CMPA #4
        BEQ fi_6
        LDAB #F_DROID1
fi_6    LDAA frames
        BITA #8
        BEQ fi_60
        INCB
fi_60   JSR putfig
fi_7    LDX rob
        LDAB #RLEN
        ABX
        CPX #robots+4*RLEN
        BNE fi_5
        BSR man
        LDAA hsecs
        BEQ fi_ret
        LDD hx
        STD ux
        LDAB #F_HEART1
        LDAA frames
        BITA #4
        BEQ fi_8
        INCB
fi_8    BRA putfig
fi_ret  RTS

; Block A at ux, uy: its picture with all it covers.
putblock ANDA #$0F
        ADDA #4
        TAB
        ASLB
        ASLB
        ASLB
        LDX #tiles
        ABX
        STX patp
        LDX #blockfig+2
pb_1    STX dstp
        LDX patp
        LDAA 0,X
        INX
        STX patp
        LDAB #255
        LDX dstp
        STD 0,X
        INX
        INX
        CPX #blockfig+18
        BNE pb_1
        LDX #blockfig
        BRA putat

man     LDAA state
        BEQ fi_ret              ; the title
        LDD px
        STD ux
        LDAB pface
        LDAA state
        CMPA #DEAD
        BNE ma_1
        LDAA timer              ; round and round, and gone
        LDAB #F_PUFF1
        CMPA #12
        BCS ma_2
        LSRA
        LSRA
        ANDA #3
        LDX #spin
        TAB
        ABX
        LDAB 0,X
ma_1    ASLB
        LDAA pcnt
        BITA #8
        BEQ ma_2
        INCB
ma_2    CMPB #F_PUFF1
        BNE putfig
        CMPA #6
        BCC putfig
        CMPA #0
        BNE ma_3
        RTS
ma_3    INCB
; Figure B at ux, uy.
putfig  ASLB
        LDX #figures
        ABX
putat   LDAA ux
        LSRA
        INCA
        STAA postx
        LDAA uy
        LSRA
        INCA
        SUBA off
        ADDA #8
        BMI pf_ret
        BEQ pf_ret
        CMPA #40
        BCC pf_ret
        LDAB #8
        STAB height
        JMP sprite
pf_ret  RTS
spin    FCB 0,1,3,2
blockfig FDB blockfig+2
        RMB 16

        INCLUDE "../lib/sprite.asm"

        INCLUDE "../lib/message.asm"

        INCLUDE "../lib/text.asm"
;            0123456789012345678901
m_title FCB "    SKOOT  PRESS SPACE"
m_score FCB " SC 000000  TOP 000000"
m_sheet FCB "SHEET 00    3 LIVES   "
m_done  FCB "     SHEET CLEARED    "
m_all   FCB "  ALL 16 SHEETS DONE  "
m_over  FCB "       GAME OVER      "
m_pause FCB "PAUSE   A Z TO LOOK   "

; ---------------------------------------------------------------- sound
s_break FDB 900,16,1400,24,0,0
s_push  FDB 1700,20,1500,20,0,0
s_fruit FDB 388,50,291,50,231,90,0,0
s_heart FDB 291,40,231,40,194,40,146,80,0,0
s_power FDB 231,60,194,60,173,60,146,60,130,120,0,0
s_eat   FDB 300,30,240,30,190,30,150,30,120,60,0,0
s_boxed FDB 462,70,388,70,308,70,231,160,0,0
s_die   FDB 300,80,360,80,430,80,520,80,620,90,740,100,900,260,0,0
s_start FDB 388,110,308,110,259,110,308,110,194,260,0,0
s_done  FDB 291,110,231,110,194,110,146,220,194,110,146,420,0,0
s_over  FDB 582,300,693,300,776,300,924,700,0,0

        INCLUDE "../lib/show.asm"

; --------------------------------------------------------------- the panel
; Every other picture a part of it: the score, or a row of bytes of the map: the player
; (it flashes), the fruit, the robots, and at the right what the view shows.
panel   LDAA part4              ; not by frames: some of them are not shown
        INCA
        ANDA #7
        STAA part4
        LSRA
        BCS far_3
        JMP pn_ret0
far_3
        TAB
        STAB pg
        TSTB
        BNE pn_map
        LDX #ptext
        LDD score
        JSR dec5
        LDAA #'0'
        STAA ptext+5
        LDX #ptext
        STX sprp
        LDX #strip
        LDAA #6
        STAA cnt
        JSR puttextn
        LDX #shown
        JMP pn_send
pn_map  LDX #strip
        LDAA #PWIDTH
pn_1    CLR 0,X
        INX
        DECA
        BNE pn_1
        LDX #fcells
pn_2    LDAA 0,X
        BEQ pn_3
        PSHX
        LDAB #3
        JSR mark
        PULX
pn_3    INX
        CPX #fcells+4
        BNE pn_2
        LDX #robots
pn_4    LDAA RON,X
        BEQ pn_5
        LDAA RCELL,X
        PSHX
        LDAB #1
        JSR mark
        PULX
pn_5    LDAB #RLEN
        ABX
        CPX #robots+4*RLEN
        BNE pn_4
        LDAA frames
        BITA #4
        BNE pn_6
        LDAA state
        BEQ pn_6
        LDAA pcell
        LDAB #3
        JSR mark
pn_6    LDAA off                ; four squares high
        LSRA
        LSRA
        INCA
        TAB
        ANDB #7
        LSRA
        LSRA
        LSRA
        INCA
        LDX #bits
        ABX
        LDAB 0,X
        SUBA pg
        BEQ pn_7
        INCA
        BNE pn_8
        LDAA #255
        MUL
        TAB
        BRA pn_9
pn_7    LDAA #255
        MUL
        BRA pn_9
pn_8    CLRB
pn_9    STAB strip+PWIDTH-1
        LDAB pg
        LDAA #PWIDTH
        MUL
        ADDD #shown
        XGDX
; strip to the LCD, if it differs from what X says is there.
pn_send STX dstp
        LDAA #PWIDTH
        STAA cnt
        LDX #strip
        STX patp
        CLR cntr
pn_10   LDX patp
        LDAA 0,X
        INX
        STX patp
        LDX dstp
        CMPA 0,X
        BEQ pn_11
        INC cntr
        STAA 0,X
pn_11   INX
        STX dstp
        DEC cnt
        BNE pn_10
        LDAA cntr
        BEQ pn_ret
        LDAA #PX
        STAA xs
        LDAA #PWIDTH
        STAA n
        LDX #strip
        JMP sp_1
pn_ret  RTS

; Square A on the map: two columns of dots, B and that turned around (3: all).
mark    STAB tmp
        SUBA #13
        CLRB
ma_4    CMPA #12
        BCS ma_5
        SUBA #12
        INCB
        BRA ma_4
ma_5    ASLA
        STAA tmp+1              ; the column
        ASLB                    ; the row of dots
        INCB
        TBA
        LSRA
        LSRA
        LSRA
        INCA                    ; its row of bytes
        ANDB #7
        SUBA pg
        BEQ ma_6
        INCA
        BNE ma_ret
        CMPB #7                 ; the lower dot may be in the next one
        BNE ma_ret
        LDAA tmp
        LSRA
        LDAB #1
        BRA ma_8
ma_6    LDX #bits
        ABX
        LDAA 0,X
        PSHA
        LDAB tmp
        MUL
        STAB masks
        PULA
        LDAB #2
        MUL
        LDAA tmp
        CMPA #1
        BEQ ma_9
        LDAB masks
ma_9    LDAA masks
ma_8    PSHB
        PSHA
        LDX #strip
        LDAB tmp+1
        ABX
        PULA
        ORAA 0,X
        STAA 0,X
        PULB
        ORAB 1,X
        STAB 1,X
ma_ret  RTS
pn_ret0 RTS
part4   RMB 1
ptext   RMB 6
strip   RMB 24
shown   RMB 4*PWIDTH

; --------------------------------------------------------- clock and keys
        INCLUDE "../pacman/clock.asm"
getkeys BSR tick
        LDAA held
        STAA keys
        LDAA hits
        CLR hits
        STAA newk
        RTS
        INCLUDE "../pacman/keys.asm"
        INCLUDE "../lib/random.asm"

        INCLUDE "tables.asm"
endcode
buf     EQU endcode+STRIDE      ; with a row of bytes above and one below
bg      EQU buf+4*STRIDE+100
floor   EQU bg+VIEW*BGCOL
letters EQU floor+2*CELLS
copy    EQU letters+88
memend  EQU copy+16*VIEW+7
