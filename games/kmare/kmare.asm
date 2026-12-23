; KMARE for the Epson HX-20's own LCD, 120 x 32 dots. HD6301 machine code,
; called from BASIC.
;
; A knight walks through a world that moves from right to left, one dot for
; every two pictures, and shoots at what comes at him. The world is endless in
; columns of dots, numbered modulo 256; way is the one at the left of the view.
; ring has the picture of the ground alone for 128 of them, twice in a row; roof
; and floor say for each which rows can be walked on: from roof up to floor. The
; rest is forest, rock, ruins, or water beside a bridge. It does not stop what
; flies, but the knight; when it pushes him out of the view he is lost.
;
; What comes, and when, is in the scripts at the end. Places across have 32
; added for all but the knight and his arrows, so that a thing can leave the
; view at the left.

KSC     EQU $20         ; keyboard columns, low = selected
KRTN07  EQU $22         ; keyboard rows 0-7, low = pressed
KRTN89  EQU $28         ; bit 1: row 9 (SHIFT in column 5); bit 7: LCD ready
LCDCTL  EQU $26
LCDDATA EQU $2A
LCDSHAD EQU $4F
FRC     EQU $09         ; free-running counter, 614.4 kHz

PERIOD  EQU 120         ; for a picture, in 0.417 ms: 50 ms
VIEW    EQU 90          ; columns of the world
LCD     EQU 100         ; from a byte to the same as the LCD has it
STRIDE  EQU 200         ; to the next row of bytes
SPRITES EQU buf+2       ; where the figures' rows of dots are counted from
COPYLEN EQU 5*VIEW/2+1  ; the instructions to copy a row of bytes
KEEPLEN EQU 48*6+1
AHEAD   EQU 112         ; columns made ahead of way
PX      EQU 97          ; the panel
K_UP    EQU $01         ; A
K_LEFT  EQU $02         ; K
K_DOWN  EQU $04         ; Z
K_RIGHT EQU $08         ; L
K_GO    EQU $10         ; SPACE: shoot
K_PAUSE EQU $20
K_QUIT  EQU $40
K_COLOR EQU $80         ; C, not used

TITLE   EQU 0           ; states
PLAY    EQU 1
DEAD    EQU 2
CLEARED EQU 3
OVER    EQU 4
READY   EQU 5

OFFX    EQU 32

EX      EQU 0           ; foes: left side + OFFX, 8.8
EY      EQU 2           ; top row, 8.8
KIND    EQU 4           ; 0: free
HP      EQU 5           ; for an orb: what it is, 0 weapon, 1 shield, 2 boots
AGE     EQU 6
EB      EQU 7           ; bat, orb: the row it flies about; slime: 0 up, 1 down
ELEN    EQU 8
NFOES   EQU 8
BAT     EQU 1           ; kinds
GHOST   EQU 2
SOLDIER EQU 3
STATUE  EQU 4
SLIME   EQU 5
RIDER   EQU 6
ORB     EQU 7
BANG    EQU 8
MODE    EQU $10         ; in a script: the world from here on
RIVER   EQU $20         ; a river; the first row of its bridge
BLOCKS  EQU $40         ; bit 0-3: a block in row 0, 8, 16, 24
BEAST   EQU $FF
ANY     EQU $FF         ; a row by chance

QX      EQU 0           ; blocks: left side + OFFX; 0: free
QY      EQU 1
QS      EQU 2           ; hits until it opens, 0: open
QK      EQU 3           ; what is in it: 0 coin, 1 crown, 2 clock, 3 star
QLEN    EQU 4
NBLOCKS EQU 6

SX      EQU 0           ; arrows: column of the view
SY      EQU 1
SK      EQU 2           ; 0: free
SLEN    EQU 3
NSHOTS  EQU 8
ARROW   EQU 1
FIRE    EQU 2           ; goes through what it hits
ALLSHOT EQU NSHOTS*SLEN

BX      EQU 0           ; their bullets: 8.8, + OFFX; 0: free
BY      EQU 2
BVX     EQU 4
BVY     EQU 6
BLEN    EQU 8
NBULLS  EQU 6
RIGHT   EQU VIEW+OFFX
BRIDGE  EQU 11          ; rows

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
gohit   RMB 1           ; SPACE has been pressed
frames  RMB 1

way     RMB 1
scrolled RMB 1          ; the world has moved a dot for this picture
newcol  RMB 1           ; making the world: the next column
roofn   RMB 1           ; what it is there, and where that goes to
floorn  RMB 1
roofa   RMB 1
floora  RMB 1
runl    RMB 1           ; columns until the next change
mode    RMB 1           ; 0 open ground, 1 forest, 2 rock, 3 ruins
rivt    RMB 1           ; a river: columns still to do
rivb    RMB 2           ; its bridge: roof and floor
tex     RMB 1           ; what this column is made of
texp    RMB 2

state   RMB 1
timer   RMB 1           ; pictures left in this state
stage   RMB 1
rank    RMB 1           ; how hard: 1 to 10
score   RMB 2
best    RMB 2
nextup  RMB 2           ; the score for another knight
lives   RMB 1

sx      RMB 2           ; the knight, 8.8
sy      RMB 2
vel     RMB 2
newp    RMB 2
tstx    RMB 1
tsty    RMB 1
inv     RMB 1           ; pictures he cannot be hit
cool    RMB 1           ; until the next arrow
weapon  RMB 1           ; bit 0: two arrows, bit 1: fire
shield  RMB 1           ; bullets it still stops
boots   RMB 1
frozen  RMB 1           ; pictures the monsters stand still

script  RMB 2           ; the next thing to come, 0: no more
wait4   RMB 1           ; in so many columns
ekind   RMB 1           ; it, and its row or number
erow    RMB 1
wkind   RMB 1           ; the group that is coming
wleft   RMB 1
wtime   RMB 1
wgap    RMB 1
wrow    RMB 1

blocks  RMB NBLOCKS*QLEN
foes    RMB NFOES*ELEN
shots   RMB ALLSHOT
bullets RMB NBULLS*BLEN
foe     RMB 2           ; the one at work
ex      RMB 1
ey      RMB 1
aimx    RMB 1
aimy    RMB 1

bossx   RMB 1           ; the beast: its column of the view, 255: none
bossy   RMB 1
bossv   RMB 1           ; 1 or -1
bosshp  RMB 1
bosst   RMB 1
bossage RMB 1
bosskind RMB 1          ; 0 to 2
bossold RMB 2           ; where it was in the picture that is kept

seed    RMB 2
cntr    RMB 1
dashn   RMB 1
dots    RMB 4           ; a new column
force   RMB 2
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
        LDX #buf                ; an empty picture on an empty LCD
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
        JSR makekeep
        LDD #0
        STD best
        STD score
        STAA frames
        STAA gohit
        LDD FRC
        ORAB #1
        STD seed
        JSR title
        LDD clock
        STD turnt
        BRA loop

        INCLUDE "../lib/copy.asm"

; ------------------------------------------------------------ the pictures
loop    INC frames
        JSR play
        JSR scroll
        JSR newcols
        JSR events
        JSR walk
        JSR fire
        JSR moveshots
        JSR movefoes
        JSR beast
        JSR movebull
background LDAB way             ; the world
        ANDB #127
        PSHB
        LDX #ring
        ABX
        JSR copy
        PULB
        PSHB
        LDX #ring+256
        ABX
        JSR copy+COPYLEN
        PULB
        PSHB
        LDX #ring+512
        ABX
        JSR copy+2*COPYLEN
        PULB
        LDX #ring+768
        ABX
        JSR copy+3*COPYLEN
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
        BITA #K_GO
        BEQ lo_3
        INC gohit
lo_3    BITA #K_PAUSE
        BEQ lo_4
        LDAA state
        CMPA #PLAY
        BEQ pause
lo_4    LDD clock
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
        JMP loop
quit    RTS
pause   JSR getkeys
        LDAA newk
        BITA #K_QUIT
        BNE quit
        BITA #K_PAUSE+K_GO
        BEQ pause
        LDD clock
        STD turnt
        JMP loop

; ------------------------------------------------------------- the game
; What the state asks for.
play    LDAB state
        CMPB #PLAY
        BNE pl_1
        CLR gohit
        LDAA inv
        BEQ pl_ret
        DEC inv
pl_ret  RTS
pl_1    CMPB #TITLE
        BEQ pl_go
        LDAA timer
        BEQ pl_2
        DEC timer
        CLR gohit
        RTS
pl_2    CMPB #OVER
        BEQ pl_over
        CLR msg
        CMPB #READY
        BEQ pl_race
        CMPB #DEAD
        BEQ pl_dead
        INC stage               ; CLEARED
        JMP newstage
pl_race LDAA #PLAY
        STAA state
        RTS
pl_dead LDAA lives
        BEQ pl_end
        BSR nobody
        JSR newman
        BRA pl_race
pl_end  LDD score
        SUBD best
        BLS pl_e1
        LDD score
        STD best
pl_e1   LDAA #OVER
        LDAB #20
        STD state
        LDX #s_over
        JSR sound
pl_over LDAA frames             ; the score, and now and then: press space
        ANDA #63
        BNE pl_go
        LDX #m_space
        LDAA frames
        BITA #64
        BNE pl_o1
        LDX #m_score
        JSR message
        LDX #line+6
        LDD score
        JSR dec5
        LDX #line+17
        LDD best
        JSR dec5
        BRA pl_go
pl_o1   JSR message
pl_go   LDAA gohit
        BEQ pl_ret2
        BRA newgame
pl_ret2 RTS

nobody  LDX #foes               ; also the arrows and bullets, right after them
no_1    CLR 0,X
        INX
        CPX #foe
        BNE no_1
        CLR wleft
        CLR frozen
        RTS

title   LDD #0
        STD state
        STAA stage
        STAA lives
        LDX #m_title
        JSR message
        BSR setstage
        LDAA #1                 ; a forest to look at
        STAA mode
        LDD #0
        STD script
        RTS

newgame LDD #0
        STD score
        STAA weapon
        LDD #5000
        STD nextup
        LDAA #3
        STAA lives
        LDAA #1
        STAA stage
        BSR setstage
        JSR newman
        BRA ne_1
newstage BSR setstage
ne_1    LDX #m_stage
        JSR message
        LDAB stage
        CLRA
        LDX #line+6
        JSR dec2
        LDAA #READY
        LDAB #40
        STD state
        CLR gohit
        LDX #s_start
        JMP sound

setstage JSR nobody
        LDX #blocks
ss_0    CLR 0,X
        INX
        CPX #foes
        BNE ss_0
        LDD #$FEFE              ; the panel anew
        STD shown
        STD shown+2
        LDAB stage
        CMPB #10
        BCS ss_1
        LDAB #10
ss_1    STAB rank
        LDAA stage              ; one of three scripts
        BNE ss_2
        INCA
ss_2    DECA
ss_3    SUBA #3
        BCC ss_3
        ADDA #3
        STAA bosskind
        TAB
        LDX #scripts
        ABX
        ABX
        LDX 0,X
        LDAA 0,X
        STAA wait4
        STX script
        LDAA #255
        STAA bossx
        STAA bossold
        CLR mode                ; open ground all over the view
        CLR rivt
        LDAA #1
        STAA tex
        LDD #32
        STD roofn
        STD roofa
        STAB runl
        LDAA way
        STAA newcol
        JMP newcols

; Another knight, where there is room. He keeps half of what he could shoot.
newman  LDAA weapon
        BEQ nw_0
        DEC weapon
nw_0    LDD #0
        STAA shield
        STAA boots
        STAA cool
        LDAA #$FE
        STAA shown+2
        LDAA #60
        STAA inv
        LDD #$0800
        STD sx
        LDX #blocks             ; no blocks near him
nw_1    LDAA QX,X
        CMPA #OFFX+20
        BCC nw_2
        CLR QX,X
nw_2    LDAB #QLEN
        ABX
        CPX #blocks+NBLOCKS*QLEN
        BNE nw_1
        LDD #32                 ; the middle of what is free all along
        STD dots
        LDAA #8
        STAA cntr
nw_3    LDAB cntr
        BSR world
        CMPA dots
        BLS nw_4
        STAA dots
nw_4    CMPB dots+1
        BCC nw_5
        STAB dots+1
nw_5    INC cntr
        LDAA cntr
        CMPA #16
        BNE nw_3
        LDAA dots
        ADDA dots+1
        LSRA
        SUBA #4
        CLRB
        STD sy
        RTS

; Roof in A and floor in B at column B of the view; leaves X alone.
world   PSHX
        ADDB way
        ANDB #127
        LDX #roof
        ABX
        LDAA 0,X
        LDAB 128,X
        PULX
        RTS

        INCLUDE "../lib/random.asm"

points  ADDD score
        BCC po_1
        LDD #$FFFF
po_1    STD score
        SUBD nextup             ; another knight?
        BCS po_ret
        LDD nextup
        ADDD #5000
        BCC po_2
        LDD #$FFFF
po_2    STD nextup
onemore LDAA lives
        CMPA #5
        BCC po_ret
        INC lives
        LDX #s_up
        JMP sound
po_ret  RTS

; The knight is hit.
hurt    LDAA state
        CMPA #PLAY
        BNE po_ret
        LDAA inv
        BNE po_ret
lost    DEC lives
        LDAA #DEAD
        LDAB #36
        STD state
        LDAA lives
        BNE hu_2
        LDX #m_over
        JSR message
hu_2    LDX #s_crash
        JMP sound

; ------------------------------------------------------------- the world
; Every other picture a dot on, but not while there is a beast.
scroll  CLR scrolled
        LDAA state
        CMPA #DEAD
        BEQ sw_ret
        CMPA #PLAY
        BNE sw_1
        LDAA bossx
        CMPA #255
        BNE sw_ret
sw_1    LDAA frames
        BITA #1
        BNE sw_ret
        INC scrolled
        INC way
        LDX #blocks             ; the blocks go along
sw_2    LDAA QX,X
        BEQ sw_4
        DECA
        CMPA #OFFX-8
        BHI sw_3
        CLRA
sw_3    STAA QX,X
sw_4    LDAB #QLEN
        ABX
        CPX #blocks+NBLOCKS*QLEN
        BNE sw_2
sw_ret  RTS

; Makes columns until there are AHEAD of them, from way on.
newcols LDAA newcol
        SUBA way
        CMPA #AHEAD
        BCS nc_0
        RTS
nc_0    LDAA mode               ; walls on their way out stay what they were
        BEQ nc_0a
        STAA tex
nc_0a
        LDAA rivt
        BEQ nc_land
        DEC rivt
        CMPA #21                ; before a river the walls go away
        BCC nc_open
        CMPA #7
        BCS nc_bare
        LDD rivb                ; the river
        STD roofn
        CLR tex
        JMP nc_put
nc_bare LDD #32                 ; and it begins with open ground again
        STD roofn
        STD roofa
        LDAA #1
        STAA runl
        STAA tex                ; not water
        BRA nc_put
nc_open LDD #32
        STD roofa
        BRA nc_step
nc_land DEC runl
        BNE nc_step
        JSR random              ; another place
        ANDA #15
        ADDA #8
        STAA runl
        LDD #32
        STD roofa
        LDAA mode
        BEQ nc_step
        JSR random              ; 1 to 8 dots thick
        ANDA #7
        INCA
        STAA roofa
        JSR random
        ANDA #7
        ADDA #24
        STAA floora
        LDAA mode
        CMPA #3
        BNE nc_step
        LDD roofa               ; ruins: in fours
        ANDA #$0C
        ANDB #$1C
        STD roofa
nc_step LDAA mode
        CMPA #3
        BNE nc_1
        LDD roofa               ; ruins: at once
        STD roofn
        BRA nc_put
nc_1    LDAA roofn              ; a dot nearer
        CMPA roofa
        BEQ nc_3
        BCS nc_2
        DEC roofn
        BRA nc_3
nc_2    INC roofn
nc_3    LDAA floorn
        CMPA floora
        BEQ nc_put
        BCS nc_3a
        DEC floorn
        BRA nc_put
nc_3a   INC floorn
nc_put  LDAB newcol
        ANDB #127
        LDX #roof
        ABX
        LDAA roofn
        STAA 0,X
        LDAA floorn
        STAA 128,X
        LDAA tex                ; its picture: 4 bytes
        LDAB #32
        MUL
        ADDD #texture
        STD texp
        LDAB newcol
        ANDB #15
        ASLB
        CLRA
        ADDD texp
        STD texp
        CLR cntr
nc_b    LDAB cntr
        ASLB
        ASLB
        ASLB
        LDAA roofn
        JSR upto                ; the dots above the free part
        STAA solid
        LDAB cntr
        ASLB
        ASLB
        ASLB
        LDAA floorn
        JSR upto                ; and below it
        COMA
        ORAA solid
        STAA solid
        LDX texp
        LDAB cntr
        ANDB #1
        ABX
        ANDA 0,X
        LDAB tex
        BNE nc_c
        LDAB newcol             ; the planks of a bridge
        ANDB #3
        BNE nc_c
        LDAB solid
        COMB
        STAB solid
        ORAA solid
nc_c    LDX #dots
        LDAB cntr
        ABX
        STAA 0,X
        INC cntr
        LDAA cntr
        CMPA #4
        BNE nc_b
        LDAA roofn              ; the edges
        BEQ nc_d
        DECA
        BSR setdot
nc_d    LDAA floorn
        CMPA #32
        BCC nc_e
        BSR setdot
nc_e    LDAA tex                ; now and then a tuft, but not on a bridge
        BEQ nc_9
        JSR random
        CMPA #26
        BCC nc_9
        JSR random
        ANDA #31
        CMPA roofn
        BLS nc_9
        CMPA floorn
        BCC nc_9
        BSR setdot
nc_9    LDAB newcol
        ANDB #127
        LDX #ring
        ABX
        LDAA dots
        STAA 0,X
        STAA 128,X
        XGDX
        ADDD #256
        XGDX
        LDAA dots+1
        STAA 0,X
        STAA 128,X
        XGDX
        ADDD #256
        XGDX
        LDAA dots+2
        STAA 0,X
        STAA 128,X
        XGDX
        ADDD #256
        XGDX
        LDAA dots+3
        STAA 0,X
        STAA 128,X
        INC newcol
        JMP newcols
; The dots of the byte that begins in row B, that are above row A.
upto    SBA
        BPL up_1
        CLRA
up_1    CMPA #8
        BLS up_2
        LDAA #8
up_2    TAB
        LDX #ones
        ABX
        LDAA 0,X
        RTS
; The dot in row A of the new column.
setdot  TAB
        LSRB
        LSRB
        LSRB
        ANDA #7
        PSHB
        TAB
        LDX #bits
        ABX
        LDAA 0,X
        PULB
        LDX #dots
        ABX
        ORAA 0,X
        STAA 0,X
        RTS

; ------------------------------------------------------------- what comes
events  LDAA state
        CMPA #PLAY
        BEQ ev_0
ev_ret  RTS
ev_0    LDAA wleft              ; the rest of a group
        BEQ ev_1
        LDAA frozen
        BNE ev_1
        DEC wtime
        BNE ev_1
        LDAA wgap
        STAA wtime
        DEC wleft
        LDAA wkind
        JSR newfoe
ev_1    LDAA scrolled
        BEQ ev_ret
        LDX script
        BEQ ev_ret
        DEC wait4
        BNE ev_ret
        LDD 1,X                 ; kind, and row or number
        STAA ekind
        STAB erow
        LDAA 3,X                ; until the next one
        STAA wait4
        INX
        INX
        INX
        STX script
        LDAA ekind
        CMPA #BEAST
        BEQ ev_beast
        BITA #MODE
        BEQ ev_2
        STAB mode
        RTS
ev_2    BITA #RIVER
        BEQ ev_3
        TBA
        ADDB #BRIDGE
        STD rivb
        LDAA #34
        STAA rivt
        RTS
ev_3    BITA #BLOCKS
        BNE ev_block
        STAA wkind              ; a group, or one
        STAB wrow
        LDX #counts-2
        LDAB wkind
        ABX
        ABX
        LDD 0,X
        STAA wleft
        STAB wgap
        LDAB #1
        STAB wtime
        RTS
ev_beast LDD #0
        STD script
        LDD #VIEW*256+6
        STD bossx               ; and bossy
        LDAA #1
        STAA bossv
        LDAA rank
        ASLA
        ASLA
        ADDA #20
        STAA bosshp
        LDAA #30
        STAA bosst
        CLR bossage
        LDX #s_boss
        JMP sound
counts  FCB 4,8, 2,24, 3,20, 1,1, 3,16, 1,1, 1,1

; Blocks, where there is room.
ev_block CLR ey
eb_1    LSR erow
        BCC eb_2
        BSR newblock
eb_2    LDAA ey
        ADDA #8
        STAA ey
        LDAA erow
        BNE eb_1
        RTS
newblock LDAB #VIEW
        BSR room
        BCS nb_ret
        LDAB #VIEW+7
        BSR room
        BCS nb_ret
        LDX #blocks
nb_1    LDAA QX,X
        BEQ nb_2
        LDAB #QLEN
        ABX
        CPX #blocks+NBLOCKS*QLEN
        BNE nb_1
nb_ret  RTS
nb_2    LDAA #RIGHT
        LDAB ey
        STD QX,X
        LDAA rank               ; 5 to 8 hits
        LSRA
        ADDA #4
        CMPA #8
        BLS nb_3
        LDAA #8
nb_3    STAA QS,X
        JSR random
        ANDA #15
        PSHX
        LDX #inside
        TAB
        ABX
        LDAA 0,X
        PULX
        STAA QK,X
        RTS
inside  FCB 0,0,0,0,0,0,0,0,2,2,2,2,3,3,3,1
; Carry set if the block does not fit at column B, or it is a bridge.
room    JSR world
        CMPA ey
        BHI rm_no
        STAA cntr
        TBA
        SUBA cntr
        CMPA #16
        BCS rm_no
        SUBB #8
        CMPB ey
        RTS                     ; carry: floor-8 below ey
rm_no   SEC
        RTS

; A foe of kind A comes in at the right. Its place in X, or carry set.
newfoe  LDX #foes
nf_0    LDAB KIND,X
        BEQ nf_1
        LDAB #ELEN
        ABX
        CPX #foes+NFOES*ELEN
        BNE nf_0
        SEC
        RTS
nf_1    STAA KIND,X
        PSHX
        TAB
        LDX #hits0-1
        ABX
        LDAA 0,X
        PULX
        STAA HP,X
        CLR AGE,X
        LDAA KIND,X
        CMPA #STATUE
        BHI nf_2
        CMPA #SOLDIER
        BCS nf_2
        JSR random              ; these do not all shoot at once
        ANDA #31
        STAA AGE,X
nf_2    LDD #RIGHT*256
        STD EX,X
        LDAA wrow
        CMPA #ANY
        BNE nf_3
        JSR random              ; 0 to 24
        LDAB #25
        MUL
nf_3    LDAB KIND,X
        CMPB #RIDER             ; comes at the knight
        BNE nf_4
        LDAA sy
nf_4    CLRB
        STD EY,X
        STAA EB,X
        LDAB KIND,X
        CMPB #STATUE
        BNE nf_5
        PSHX                    ; on the ground
        LDAB #VIEW
        JSR world
        PULX
        CMPA EY,X
        BLS nf_4a
        STAA EY,X
nf_4a   SUBB #8
        CMPB EY,X
        BCC nf_6
        STAB EY,X
        BRA nf_6
nf_5    CMPB #SLIME
        BNE nf_6
        ANDA #1
        STAA EB,X
nf_6    CLC
        RTS
hits0   FCB 1,2,2,3,2,2,0

; ------------------------------------------------------------- the knight
walk    LDAA state
        CMPA #PLAY
        BEQ wa_0
        RTS
wa_0    LDAA scrolled           ; the world may carry him along
        BEQ wa_1
        LDAA sx
        LDAB sy
        JSR blocked
        BCC wa_1
        LDAA sx
        BNE wa_00
        JMP lost
wa_00   DEC sx
wa_1    LDX #$00C0
        LDAA boots
        BEQ wa_2
        LDX #$0120
wa_2    STX vel
        LDAA keys
        BITA #K_UP
        BEQ wa_4
        LDD sy
        SUBD vel
        BCC wa_3
        LDD #0
wa_3    JSR tryy
wa_4    LDAA keys
        BITA #K_DOWN
        BEQ wa_6
        LDD sy
        ADDD vel
        CMPA #24
        BCS wa_5
        LDD #24*256
wa_5    JSR tryy
wa_6    LDAA keys
        BITA #K_LEFT
        BEQ wa_8
        LDD sx
        SUBD vel
        BCC wa_7
        LDD #0
wa_7    JSR tryx
wa_8    LDAA keys
        BITA #K_RIGHT
        BEQ items
        LDD sx
        ADDD vel
        CMPA #50                ; not into the beast
        BCS wa_9
        LDD #50*256
wa_9    JSR tryx

; An open block: he takes what was in it.
items   LDX #blocks
it_1    LDAA QX,X
        BEQ it_2
        LDAB QS,X
        BNE it_2
        SUBA #OFFX-6
        SUBA sx
        CMPA #13
        BCC it_2
        LDAA QY,X
        ADDA #6
        SUBA sy
        CMPA #13
        BCC it_2
        CLR QX,X
        PSHX
        LDAB QK,X
        BSR take
        PULX
it_2    LDAB #QLEN
        ABX
        CPX #blocks+NBLOCKS*QLEN
        BNE it_1
        RTS
take    BEQ ta_coin
        DECB
        BNE ta_1
        JMP onemore             ; crown
ta_1    DECB
        BNE ta_star
        LDAA #120               ; clock
        STAA frozen
        LDX #s_extra
        JMP sound
ta_coin LDX #s_caps
        JSR sound
        LDD #200
        JMP points
ta_star LDX #foes               ; all monsters blow up
ta_2    LDAA KIND,X
        BEQ ta_3
        CMPA #ORB
        BCC ta_3
        PSHX
        STX foe
        JSR mt_kill
        PULX
ta_3    LDAB #ELEN
        ABX
        CPX #foes+NFOES*ELEN
        BNE ta_2
        RTS

; He goes to row D or column D (8.8), if there is room.
tryy    STD newp
        TAB
        LDAA sx
        BSR blocked
        BCS tr_ret
        LDD newp
        STD sy
tr_ret  RTS
tryx    STD newp
        LDAB sy
        BSR blocked
        BCS tr_ret
        LDD newp
        STD sx
        RTS

; Carry set if he cannot be at column A, row B: 6 x 6 dots of him count.
blocked STAA tstx
        STAB tsty
        TAB
        INCB
        BSR blockcol
        BCS bl_ret
        LDAB tstx
        ADDB #6
        BSR blockcol
        BCS bl_ret
        LDX #blocks
bl_1    LDAA QX,X
        BEQ bl_2
        LDAB QS,X
        BEQ bl_2
        SUBA #OFFX-6
        SUBA tstx
        CMPA #13
        BCC bl_2
        LDAA QY,X
        ADDA #6
        SUBA tsty
        CMPA #13
        BCS bl_ret              ; carry is set
bl_2    LDAB #QLEN
        ABX
        CPX #blocks+NBLOCKS*QLEN
        BNE bl_1
        CLC
bl_ret  RTS
blockcol JSR world
        DECA
        CMPA tsty
        BGT bl_yes
        SUBB #7
        CMPB tsty
        BLT bl_yes
        CLC
        RTS
bl_yes  SEC
        RTS

; ------------------------------------------------------------- his arrows
fire    LDAA state
        CMPA #PLAY
        BNE fr_ret
        LDAA cool
        BEQ fr_1
        DEC cool
fr_ret  RTS
fr_1    LDAA keys
        BITA #K_GO
        BEQ fr_ret
        LDAA #6
        STAA cool
        LDAA weapon
        BITA #1
        BEQ fr_2
        LDAA sx
        LDAB sy
        ADDD #7*256+1
        BSR newshot
        LDAA sx
        LDAB sy
        ADDD #7*256+6
        BRA fr_3
fr_2    LDAA sx
        LDAB sy
        ADDD #7*256+4
fr_3    BSR newshot
        LDX sndp                ; only if nothing else sounds
        BNE fr_ret
        LDAA sndon
        BNE fr_ret
        LDX #s_shot
        LDAA weapon
        CMPA #2
        BCS fr_4
        LDX #s_fire
fr_4    JMP sound

; An arrow at column A, row B.
newshot STD dx
        LDX #shots
        LDAB #SLEN
ns_1    LDAA SK,X
        BEQ ns_2
        ABX
        CPX #shots+ALLSHOT
        BNE ns_1
        RTS
ns_2    LDAA weapon
        LSRA
        INCA
        STAA SK,X
        LDD dx
        STD SX,X
ns_ret  RTS

moveshots LDX #shots
ms_1    LDAA SK,X
        BEQ ms_next
        LDAB SX,X
        ADDB #5
        CMPB #VIEW-2
        BCC ms_free
        STAB SX,X
        ADDB #OFFX+3            ; its point: in a closed block?
        STAB ex
        LDAA SY,X
        STAA ey
        PSHX
        LDX #blocks
ms_2    LDAA QX,X
        BEQ ms_3
        LDAA QS,X
        BEQ ms_3
        LDAA ex
        SUBA QX,X
        CMPA #9
        BCC ms_3
        LDAA ey
        SUBA QY,X
        CMPA #8
        BCS ms_hit
ms_3    LDAB #QLEN
        ABX
        CPX #blocks+NBLOCKS*QLEN
        BNE ms_2
        PULX
        BRA ms_next
ms_hit  DEC QS,X
        BNE ms_4
        LDX #s_open
        JSR sound
        LDD #20
        JSR points
        BRA ms_5
ms_4    LDX #s_ping
        JSR sound
ms_5    PULX
ms_free CLR SK,X
ms_next LDAB #SLEN
        ABX
        CPX #shots+ALLSHOT
        BNE ms_1
        RTS

; ------------------------------------------------------------- the foes
movefoes LDAA frozen
        BEQ mf_1
        DEC frozen
mf_1    LDX #foes
mf_2    LDAB KIND,X
        BEQ mf_4
        STX foe
        LDAA frozen
        BEQ mf_3
        CMPB #ORB
        BCC mf_3
        JSR along
        BRA mf_3a
mf_3    LDX #moves-2
        ABX
        ABX
        LDX 0,X
        JSR 0,X
mf_3a   BSR meet
        LDX foe
mf_4    LDAB #ELEN
        ABX
        CPX #foes+NFOES*ELEN
        BNE mf_2
        RTS
moves   FDB mvbat,mvghost,mvsold,mvstat,mvslime,mvride,mvorb,mvbang

; Against the knight and his arrows; and out of the view.
meet    LDX foe
        LDAA KIND,X
        BEQ mt_none
        CMPA #BANG
        BNE mt_0
        JMP mt_out
mt_none RTS
mt_0    LDAA EX,X
        STAA ex
        LDAA EY,X
        STAA ey
        LDAA ex                 ; the knight: 5 dots each way
        SUBA sx
        SUBA #OFFX-5
        CMPA #11
        BCC mt_far
        LDAA ey
        SUBA sy
        ADDA #5
        CMPA #11
        BCC mt_far
        LDAA state
        CMPA #PLAY
        BNE mt_far
        LDAA KIND,X
        CMPA #ORB
        BNE mt_01
        JMP mt_orb
mt_01   LDAA inv
        BNE mt_far
        JSR hurt
        LDX foe
        JMP mt_kill
mt_far  LDX #shots              ; the arrows
mt_1    LDAB SK,X
        BEQ mt_next
        LDAA SX,X
        ADDA #OFFX+3
        SUBA ex
        CMPB #FIRE
        BEQ mt_fire
        CMPA #11
        BRA mt_2
mt_fire ADDA #3
        CMPA #14
mt_2    BCC mt_next
        LDAA SY,X
        SUBA ey
        CMPA #8
        BCC mt_next
        STX dx
        LDX foe
        LDAA KIND,X
        CMPA #ORB
        BEQ mt_turn
        CMPB #FIRE              ; fire goes on
        BEQ mt_hit
        LDX dx
        CLR SK,X
        LDX foe
mt_hit  DEC HP,X
        BEQ mt_kill
        LDX #s_ping
        JSR sound
        BRA mt_out
mt_turn LDAA HP,X               ; an orb becomes the next one
        INCA
        CMPA #3
        BNE mt_t1
        CLRA
mt_t1   STAA HP,X
        LDX dx
        CLR SK,X
        LDX #s_ping
        JSR sound
        BRA mt_out
mt_next LDAB #SLEN
        ABX
        CPX #shots+ALLSHOT
        BNE mt_1
mt_out  LDX foe
        LDAA EX,X
        CMPA #OFFX-8
        BCC mt_ret
        CLR KIND,X
mt_ret  RTS

mt_orb  CLR KIND,X              ; the knight has an orb
        LDAA #$FE
        STAA shown+2
        LDAB HP,X
        BEQ mo_w
        DECB
        BEQ mo_s
        LDAA boots
        BNE mo_more
        INC boots
        BRA mo_snd
mo_w    LDAA weapon
        CMPA #3
        BEQ mo_more
        INC weapon
        BRA mo_snd
mo_s    LDAA #5
        STAA shield
mo_snd  LDX #s_extra
        JSR sound
        LDD #50
        JMP points
mo_more LDX #s_caps
        JSR sound
        LDD #500
        JMP points

mt_kill LDAB KIND,X             ; it blows up
        LDAA #BANG
        STAA KIND,X
        CLR AGE,X
        LDX #values-1
        ABX
        LDAB 0,X
        CLRA
        JSR points
        LDX #s_bang
        JMP sound
values  FCB 10,30,30,50,20,40

; It goes along with the world, and D (8.8) to the left by itself. X is foe.
along   LDD #0
left    LDX foe
        TST scrolled
        BEQ le_1
        INCA
le_1    STD force
        LDD EX,X
        SUBD force
        STD EX,X
        RTS

mvorb   LDD #$0050
        BSR left
        LDAB AGE,X
        LSRB
        BRA mv_sin
mvbat   LDD #$0110
        BSR left
        LDAB AGE,X
mv_sin  INC AGE,X
        ANDB #31
        LDX #sines
        ABX
        LDAA 0,X
        LDX foe
        ADDA EB,X
        CMPA #24
        BLS mv_1
        LDAA #24
mv_1    STAA EY,X
        LDAA KIND,X
        CMPA #BAT
        BNE mv_ret
        LDAA AGE,X              ; from the second stage on some of them shoot
        CMPA #18
        BNE mv_ret
        LDAA rank
        CMPA #2
        BCS mv_ret
        ASLA
        ASLA
        ASLA
        STAA cntr
        JSR random
        ANDA #127
        CMPA cntr
        BCC mv_ret
        JMP shoot
mv_ret  RTS

mvghost LDD #$0060
        BSR left
        INC AGE,X
        LDAA EY,X
        CMPA sy
        BEQ mg_2
        BCS mg_1
        LDD EY,X
        SUBD #$0060
        STD EY,X
        BRA mg_2
mg_1    LDD EY,X
        ADDD #$0060
        STD EY,X
mg_2    LDAA AGE,X
        CMPA #40
        BNE mv_ret
        CLR AGE,X
        JMP shoot

mvsold  LDD #$0058
        JSR left
        BSR keepin
        BRA mo_shoot
mvstat  JSR along
mo_shoot INC AGE,X              ; shoots every now and then
        LDAA rank
        ASLA
        ASLA
        NEGA
        ADDA #72
        CMPA AGE,X
        BHI mv_ret
        CLR AGE,X
        JMP shoot

mvride  LDD #$0240
        JSR left

; Foe X stays where one can walk, a row for each picture; it looks 8 columns
; ahead.
keepin  LDAB EX,X
        SUBB #OFFX+8
        BCC ke_1
        CLRB
ke_1    JSR world
        CMPA EY,X
        BLS ke_2
        INC EY,X
        RTS
ke_2    SUBB #8
        CMPB EY,X
        BCC ke_ret
        DEC EY,X
ke_ret  RTS

mvslime LDD #$0078
        JSR left
        LDAB EX,X
        SUBB #OFFX
        BCC mz_1
        CLRB
mz_1    JSR world
        SUBB #8
        TST EB,X
        BNE mz_down
        CMPA EY,X               ; up to the roof
        BCC mz_turn
        DEC EY,X
        RTS
mz_down CMPB EY,X
        BLS mz_turn
        INC EY,X
        RTS
mz_turn LDAA EB,X
        EORA #1
        STAA EB,X
        RTS

mvbang  JSR along
        INC AGE,X
        LDAA AGE,X
        CMPA #6
        BNE ke_ret
        CLR KIND,X
        RTS

; Foe X shoots at the knight, if that is far enough to the left.
shoot   LDAA EX,X
        LDAB EY,X
        ADDB #3
; The same from A (+ OFFX), B.
shootat STD aimx                ; and aimy
        LDAB state
        CMPB #PLAY
        BNE sh_no
        SUBA #OFFX+12
        BCS sh_no
        CMPA #VIEW-14           ; not yet in the view
        BCC sh_no
        SUBA sx
        BCS sh_no
        STAA cntr               ; how far
        BSR newbull
        BCS sh_no
        LDAA sy                 ; how far up or down
        ADDA #3
        SUBA aimy
        BPL sh_c
        NEGA
sh_c    LDAB cntr
        ADDB #10
        LSRB
        LSRB
        LSRB
        CBA
        BCS sh_0
        ASLB
        ASLB
        CBA
        BCS sh_1a
        ASLB
        CBA
        BCS sh_2a
        LDD #-$00C0             ; steep
        STD BVX,X
        LDD #$0110
        BRA sh_d
sh_0    LDD #0
        BRA sh_d
sh_1a   LDD #$0078
        BRA sh_d
sh_2a   LDD #$00E0
sh_d    STD BVY,X
        LDAA sy
        ADDA #3
        CMPA aimy
        BCC sh_no
        LDD #0
        SUBD BVY,X
        STD BVY,X
sh_no   RTS
; A bullet at aimx, aimy, straight to the left: X; or carry set.
newbull LDX #bullets
        LDAB #BLEN
bu_1    LDAA BX,X
        BEQ bu_2
        ABX
        CPX #bullets+NBULLS*BLEN
        BNE bu_1
        SEC
        RTS
bu_2    LDAA rank
        LDAB #10
        MUL
        ADDD #$0110
        STD force
        LDD #0
        STD BVY,X
        SUBD force
        STD BVX,X
        LDAA aimx
        CLRB
        STD BX,X
        LDAA aimy
        STD BY,X
        CLC
        RTS

movebull LDAA frozen
        BNE mu_ret
        LDX #bullets
mu_1    LDAA BX,X
        BEQ mu_next
        LDD BX,X
        ADDD BVX,X
        STD BX,X
        CMPA #OFFX
        BCS mu_free
        LDD BY,X
        ADDD BVY,X
        STD BY,X
        CMPA #31
        BCC mu_free
        LDAA BX,X               ; the knight?
        SUBA #OFFX
        SUBA sx
        BCS mu_next
        CMPA #7
        BCC mu_next
        LDAA BY,X
        SUBA sy
        CMPA #7
        BCC mu_next
        LDAA state
        CMPA #PLAY
        BNE mu_next
        PSHX
        BSR struck
        PULX
mu_free CLR BX,X
mu_next LDAB #BLEN
        ABX
        CPX #bullets+NBULLS*BLEN
        BNE mu_1
mu_ret  RTS
struck  LDAA inv
        BNE mu_ret
        LDAA shield
        BNE sk_1
        JMP hurt
sk_1    DEC shield
        LDAA #$FE
        STAA shown+2
        LDX #s_ping
        JMP sound

; ------------------------------------------------- the beast at the end
beast   LDAA bossx
        CMPA #255
        BEQ mu_ret
        LDAB state
        CMPB #CLEARED
        BEQ mu_ret
        CMPA #63                ; comes in
        BEQ bo_1
        DEC bossx
        RTS
bo_1    LDAA frames             ; up and down
        BITA #1
        BNE bo_3
        LDAA bossy
        ADDA bossv
        STAA bossy
        BEQ bo_2
        CMPA #13
        BNE bo_3
bo_2    NEG bossv
bo_3    LDAA frames
        ANDA #7
        BNE bo_4
        INC bossage             ; after 100 s it has had enough
        BNE bo_4
        DEC bossage
        LDAA state
        CMPA #PLAY
        BNE bo_4
        LDAA #255
        STAA bossx
        JMP bo_end
bo_4    DEC bosst
        BNE bo_6
        LDAA rank
        ASLA
        NEGA
        ADDA #44
        STAA bosst
        JSR attack
bo_6    LDX #shots              ; what hits it
bo_7    LDAA SK,X
        BEQ bo_next
        LDAB SX,X
        ADDB #3
        CMPB #63+4
        BCS bo_next
        LDAA SY,X
        SUBA bossy
        BCS bo_next
        CMPA #19
        BCC bo_next
        CLR SK,X
        PSHX
        LDX #s_ping
        JSR sound
        PULX
        LDAA state
        CMPA #PLAY
        BNE bo_next
        DEC bosshp
        BEQ bo_dead
bo_next LDAB #SLEN
        ABX
        CPX #shots+ALLSHOT
        BNE bo_7
bo_ret  RTS
bo_dead LDD #1000
        JSR points
bo_end  LDX #m_done
        JSR message
        LDAB stage
        CLRA
        LDX #line+6
        JSR dec2
        LDX #foes               ; all its bullets, and what it has called
bo_8    CLR 0,X
        INX
        CPX #foe
        BNE bo_8
        LDAA #CLEARED
        LDAB #70
        STD state
        LDX #s_done
        JMP sound

; Snakes from both sides at the knight; or fire in three directions; or bats,
; and now and then something aimed.
attack  LDAA bosskind
        BEQ at_two
        DECA
        BEQ at_fan
        LDAA bossy
        ADDA #2
        STAA wrow
        CMPA #12                ; it flies 12 rows further down
        BLS at_1
        LDAA #12
        STAA wrow
at_1    LDAA #BAT
        JSR newfoe
        BCS at_2
        LDAA #60+OFFX
        STAA EX,X
at_2    LDAA bosst
        BITA #2
        BNE at_mid
        LDAA bossage
        BITA #1
        BNE bo_ret
at_mid  LDAA #63+OFFX
        LDAB bossy
        ADDB #9
        JMP shootat
at_two  LDAA #63+OFFX
        LDAB bossy
        ADDB #3
        JSR shootat
        LDAA #63+OFFX
        LDAB bossy
        ADDB #14
        JSR shootat
        LDAA rank
        CMPA #3
        BCC at_mid
        RTS
at_fan  LDAA state
        CMPA #PLAY
        BEQ far_1
        JMP bo_ret
far_1
        LDAA #63+OFFX
        LDAB bossy
        ADDB #7
        STD aimx
        JSR newbull
        BCC far_2
        JMP bo_ret
far_2
        LDD #-$0080
        STD BVY,X
        JSR newbull
        BCS at_ret
        LDD #$0080
        STD BVY,X
        JSR newbull
at_ret  RTS

; ------------------------------------------------------------- figures
; The beast takes long to draw, so its part of the picture is kept, for when it
; has not moved. There are no tufts around it.
bigship LDAB state
        CMPB #CLEARED
        BNE far_3
        JMP bs_ret
far_3
        LDAA bossx
        CMPA #255
        BEQ bs_ret
        LDAB bossy
        SUBD bossold
        BEQ bs_old
        LDD bossx
        STD bossold
        LDX #buf+2              ; an empty place
        LDAB bossx
        ABX
        LDAB bossx
        NEGB
        ADDB #VIEW
        CMPB #24
        BLS bs_1
        LDAB #24
bs_1    TSTB
        BEQ bs_draw
bs_2    CLR 0,X
        CLR STRIDE,X
        PSHX
        PSHB
        LDAB #STRIDE
        ABX
        CLR STRIDE,X
        ABX
        CLR STRIDE,X
        PULB
        PULX
        INX
        DECB
        BNE bs_2
bs_draw LDAA bossx
        STAA postx
        LDAA bosskind
        LDAB #3
        MUL
        ADDB #F_BEAST00
        STAB cntr
        LDAA bossy
        JSR figure
        LDAA bossx
        STAA postx
        LDAA bossy
        ADDA #8
        LDAB cntr
        INCB
        JSR figure
        LDAA bossx
        STAA postx
        LDAA bossy
        ADDA #16
        LDAB cntr
        ADDB #2
        JSR figure
        LDAA bossx
        CMPA #63
        BNE bs_ret
        JMP keep
bs_ret  RTS
bs_old  JMP keep+KEEPLEN

        INCLUDE "../lib/keep.asm"

figs    JSR bigship
        LDX #blocks
fi_q    LDAA QX,X
        BEQ fi_q2
        PSHX
        SUBA #OFFX
        STAA postx
        LDAB #F_BLOCK
        LDAA QS,X
        BNE fi_q1
        LDAB QK,X
        ADDB #F_COIN
fi_q1   LDAA QY,X
        JSR figure
        PULX
fi_q2   LDAB #QLEN
        ABX
        CPX #blocks+NBLOCKS*QLEN
        BNE fi_q
        LDX #foes
fi_1    LDAB KIND,X
        BEQ fi_2
        PSHX
        LDAA EX,X
        SUBA #OFFX
        STAA postx
        LDAA EY,X
        STAA ey
        LDAA HP,X
        CMPB #ORB
        BEQ fi_1b
        LDAA AGE,X
        LSRA
        LSRA
        CMPB #BANG
        BEQ fi_1b
        LDAA frames             ; two pictures of most of them in turn
        LSRA
        LSRA
        ANDA #1
        CMPB #STATUE
        BNE fi_1c
        CLRA
fi_1c   TST frozen
        BEQ fi_1b
        CLRA
fi_1b   LDX #looks-1
        ABX
        ADDA 0,X
        TAB
        LDAA ey
        JSR figure
        PULX
fi_2    LDAB #ELEN
        ABX
        CPX #foes+NFOES*ELEN
        BNE fi_1
        LDAA bossx
        CMPA #255
        BEQ fi_4
        LDAB state
        CMPB #CLEARED
        BNE fi_4
        LDAB timer              ; blows up for a while, and is gone
        CMPB #30
        BCS fi_4
        LDAA #6
        STAA cntr
fi_b    JSR random
        ANDA #15
        ADDA bossx
        STAA postx
        JSR random
        ANDA #15
        ADDA bossy
        LDAB cntr
        ANDB #1
        ADDB #F_BANG1
        JSR figure
        DEC cntr
        BNE fi_b
fi_4    LDAA state
        BEQ fi_shots
        CMPA #OVER
        BEQ fi_shots
        CMPA #DEAD
        BNE fi_5
        LDAA timer              ; the knight is lost
        CMPA #16
        BCS fi_shots
        LDAA sx
        STAA postx
        LDAB timer
        LSRB
        LSRB
        ANDB #1
        ADDB #F_BANG1
        LDAA sy
        JSR figure
        BRA fi_shots
fi_5    LDAA inv
        BITA #4
        BNE fi_7
        LDAA sx
        STAA postx
        LDAB frames
        LSRB
        LSRB
        ANDB #1                 ; F_KNIGHT1 is 0
        LDAA sy
        JSR figure
fi_7    LDAA shield
        BEQ fi_shots
        LDAA sx
        ADDA #9
        STAA postx
        LDAA sy
        INCA
        LDAB #F_SHIELD
        JSR figure
fi_shots LDX #shots
fi_8    LDAB SK,X
        BEQ fi_9
        PSHX
        LDAA #4
        CMPB #FIRE
        BNE fi_8a
        LDAA #7
fi_8a   STAA dashn
        LDD SX,X
        BSR dash
        PULX
fi_9    LDAB #SLEN
        ABX
        CPX #shots+ALLSHOT
        BNE fi_8
        LDX #bullets
fi_10   LDAA BX,X
        BEQ fi_11
        PSHX
        SUBA #OFFX
        LDAB BY,X
        PSHA
        PSHB
        LDAA #2
        STAA dashn
        PULB
        PULA
        PSHA
        PSHB
        BSR dash
        LDAA #2
        STAA dashn
        PULB
        PULA
        INCB
        BSR dash
        PULX
fi_11   LDAB #BLEN
        ABX
        CPX #bullets+NBULLS*BLEN
        BNE fi_10
        RTS
looks   FCB F_BAT1,F_GHOST1,F_SOLDIER1,F_STATUE,F_SLIME1,F_RIDER1,F_ORBW,F_BANG1

        INCLUDE "../lib/dash.asm"

; Figure B at postx, top row A.
figure  LDX #figures
        ASLB
        ASLB
        ABX
        LDAB 2,X
        STAB height             ; its width, really
        TSTA
        BPL fg_1
        CLRA
fg_1    CMPA 3,X                ; not below the picture
        BLS fg_2
        LDAA 3,X
fg_2
        INCLUDE "../lib/sprite.asm"

; ------------------------------------------------------------- messages
        INCLUDE "../lib/message.asm"
        INCLUDE "../lib/text.asm"
;            0123456789012345678901
m_title FCB "    KMARE  PRESS SPACE"
m_space FCB " PRESS SPACE TO START "
m_stage FCB "STAGE 00   GET READY  "
m_done  FCB "STAGE 00   CLEARED    "
m_over  FCB "       GAME OVER      "
m_score FCB "SCORE 00000 BEST 00000"

; ---------------------------------------------------------------- sound
s_shot  FDB 420,24,300,24,0,0
s_fire  FDB 700,30,420,30,300,24,0,0
s_ping  FDB 150,40,0,0
s_open  FDB 388,50,259,50,194,70,0,0
s_bang  FDB 1300,40,2100,50,0,0
s_caps  FDB 388,60,291,100,0,0
s_extra FDB 388,60,308,60,259,60,194,140,0,0
s_up    FDB 291,80,231,80,194,80,146,200,0,0
s_boss  FDB 1100,200,1400,200,1100,200,1400,300,0,0
s_crash FDB 900,60,2400,80,1300,60,2700,120,1700,70,2900,160,2100,100,2950,300,0,0
s_start FDB 582,160,462,160,388,160,291,300,346,160,291,500,0,0
s_done  FDB 388,160,346,160,308,160,291,300,231,160,194,600,0,0
s_over  FDB 582,360,693,360,776,360,924,900,0,0

        INCLUDE "../lib/show.asm"

; --------------------------------------------------------------- the panel
; One of its four rows each time, if it has changed: score, stage, extras,
; ships.
panel   LDAB frames
        ANDB #3
        STAB pg
        BNE pa_1
        LDAA score+1
        BRA pa_4
pa_1    CMPB #2
        BEQ pa_2
        BCC pa_3
        LDAA stage
        BRA pa_4
pa_2    LDAA #1                 ; whoever changes them sets shown+2
        BRA pa_4
pa_3    LDAA lives
pa_4    LDX #shown
        ABX
        CMPA 0,X
        BNE pa_5
        RTS
pa_5    STAA 0,X
        CMPB #2
        BEQ pa_ext
        BCC pa_ships
        TSTB
        BNE pa_stage
        LDX #ptext
        LDD score
        JSR dec5
        JMP pa_txt
pa_stage LDX #'S'*256+'T'
        STX ptext
        LDAA #' '
        STAA ptext+2
        LDAB stage
        CLRA
        LDX #ptext+3
        JSR dec2
        BRA pa_txt
pa_ships LDX #digits
        CLRA
pa_6    CMPA lives              ; one figure of 4 columns for each
        PSHA
        BCC pa_7
        LDD #$1C3E              ; a helmet
        STD 0,X
        LDD #$2C00
        BRA pa_8
pa_7    LDD #0
        STD 0,X
pa_8    STD 2,X
        LDAB #4
        ABX
        PULA
        INCA
        CMPA #5
        BNE pa_6
        BRA pa_send
pa_ext  CLR cntr                ; a letter for each that can be had
        LDAA #'W'               ; weapon and shield, and B: boots
        STAA ptext
        LDAA weapon
        ADDA #'1'
        STAA ptext+1
        LDAA #'S'
        STAA ptext+2
        LDAA shield
        ADDA #'0'
        STAA ptext+3
        LDAA #' '
        LDAB boots
        BEQ pa_9
        LDAA #'B'
pa_9    STAA ptext+4
pa_txt  BSR pa_put
pa_send LDAA #PX
        STAA xs
        LDAA #20
        STAA n
        LDX #digits
        JMP sp_1
pa_put  LDX #ptext
        STX sprp
        LDX #digits
        LDAA #5
        STAA cnt
        JMP puttextn
shown   RMB 4
ptext   RMB 5
digits  RMB 20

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

; ------------------------------------------------------------- the scripts
; Columns to wait, what comes, its row or number. The world changes at the right
; end of what has been made: 22 columns later than the foes.
scripts FDB stage1,stage2,stage3
stage1  FCB 10,BAT,4,       30,BLOCKS,4,    20,SOLDIER,ANY, 35,ORB,8,       20,BAT,12
        FCB 10,MODE,1,      25,GHOST,4,     30,BLOCKS,2,    20,SLIME,ANY,   35,STATUE,4
        FCB 20,BAT,6,       15,RIVER,10,    20,SOLDIER,14,  40,BLOCKS,6,    20,RIDER,0
        FCB 15,ORB,6,       25,SLIME,ANY,   30,STATUE,20,   25,BLOCKS,4,    25,GHOST,16
        FCB 20,BAT,2,       10,RIVER,3,     35,RIDER,0,     30,SOLDIER,ANY, 25,BLOCKS,2
        FCB 20,ORB,10,      5,MODE,0,       30,BAT,10,      35,SLIME,ANY,   45,BEAST,0
stage2  FCB 10,MODE,2,      10,SOLDIER,ANY, 35,BLOCKS,2,    15,BAT,8,       25,STATUE,12
        FCB 20,ORB,4,       20,RIVER,18,    20,GHOST,10,    35,BLOCKS,4,    20,RIDER,0
        FCB 20,SLIME,ANY,   30,SOLDIER,ANY, 20,RIVER,2,     30,STATUE,4,    25,BLOCKS,6
        FCB 20,BAT,0,       25,ORB,10,      25,RIDER,0,     20,GHOST,20,    25,RIVER,12
        FCB 35,SLIME,ANY,   25,BLOCKS,2,    20,STATUE,16,   30,SOLDIER,ANY, 20,ORB,6
        FCB 10,MODE,0,      20,RIDER,0,     25,BAT,8,       45,BEAST,0
stage3  FCB 10,MODE,3,      10,GHOST,12,    30,STATUE,4,    20,BLOCKS,4,    20,STATUE,24
        FCB 25,SLIME,ANY,   25,ORB,8,       20,RIDER,0,     20,SOLDIER,ANY, 25,BLOCKS,6
        FCB 15,RIVER,6,     30,BAT,4,       30,GHOST,20,    20,STATUE,12,   25,RIDER,0
        FCB 25,BLOCKS,2,    15,RIVER,16,    30,SLIME,ANY,   30,ORB,4,       20,SOLDIER,ANY
        FCB 30,BLOCKS,4,    15,BAT,12,      25,STATUE,8,    20,RIDER,0,     15,MODE,0
        FCB 25,ORB,10,      25,GHOST,8,     40,BEAST,0
        FCB 0

        INCLUDE "tables.asm"
endcode
buf     EQU endcode
roof    EQU buf+4*STRIDE
floor   EQU roof+128
ring    EQU floor+128
copy    EQU ring+1024
letters EQU copy+4*COPYLEN
kept    EQU letters+88
keep    EQU kept+96
memend  EQU keep+2*KEEPLEN
