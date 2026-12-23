; NOVA for the Epson HX-20's own LCD, 120 x 32 dots. HD6301 machine code,
; called from BASIC.
;
; A space ship over a world that moves from right to left, one dot for every
; picture. The world is endless in columns of dots, numbered modulo 256; way is
; the one at the left of the view. ring has the picture of the world alone for
; 128 of them, twice in a row; roof and floor say for each how many dots hang
; from above, and which row is the first of the ground (32: none).
;
; What comes, and when, is in the scripts at the end. Places across have 32
; added for all but the ship and its shots, so that a thing can leave the view
; at the left.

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
K_GO    EQU $10         ; SPACE: fire
K_PAUSE EQU $20
K_QUIT  EQU $40
K_COLOR EQU $80         ; C: take the marked extra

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
HP      EQU 5
AGE     EQU 6
WAVE    EQU 7           ; which formation
EB      EQU 8           ; the row it flies about
ELEN    EQU 9
NFOES   EQU 8
FAN     EQU 1           ; kinds: also their figure
CHASER  EQU 2
GUN     EQU 3
ROOFGUN EQU 4
WALKER  EQU 5
DASHER  EQU 6
CARRIER EQU 7
CAPSULE EQU 8
BANG    EQU 9
MODE    EQU $10         ; in a script: the world from here on
BOSS    EQU $FF

SX      EQU 0           ; shots: column of the view
SY      EQU 1
SK      EQU 2           ; 0: free
SLEN    EQU 3
NSHOTS  EQU 8           ; and a missile after them
SHOT    EQU 1
LASER   EQU 2
MISSILE EQU 3

BX      EQU 0           ; their bullets: 8.8, + OFFX; 0: free
BY      EQU 2
BVX     EQU 4
BVY     EQU 6
BLEN    EQU 8
NBULLS  EQU 6
ALLSHOT EQU NSHOTS*SLEN+SLEN
RIGHT   EQU VIEW+OFFX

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
newcol  RMB 1           ; making the world: the next column
roofn   RMB 1           ; what it is there, and where that goes to
roofa   RMB 1
floorn  RMB 1
floora  RMB 1
runl    RMB 1           ; columns until the next change
mode    RMB 1           ; 0 space, 1 hills, 2 a cave, 3 a cave of blocks

state   RMB 1
timer   RMB 1           ; pictures left in this state
stage   RMB 1
rank    RMB 1           ; how hard: 1 to 10
score   RMB 2
best    RMB 2
nextup  RMB 2           ; the score for another ship
lives   RMB 1

sx      RMB 2           ; the ship, 8.8
sy      RMB 2
vel     RMB 2
inv     RMB 1           ; pictures it cannot be hit
cool    RMB 1           ; until the next shot
sel     RMB 1           ; the marked extra, 0: none
speedup RMB 1           ; the extras it has, in this order
missile RMB 1
laser   RMB 1
option  RMB 1
barrier RMB 1
trail   RMB 32          ; where it was, for the options
trailp  RMB 1

script  RMB 2           ; the next thing to come, 0: no more
wait4   RMB 1           ; in so many columns
wkind   RMB 1           ; the formation that is coming
wleft   RMB 1
wtime   RMB 1
wgap    RMB 1
wrow    RMB 1
waveno  RMB 1
wkills  RMB 1

foes    RMB NFOES*ELEN
shots   RMB ALLSHOT
bullets RMB NBULLS*BLEN
foe     RMB 2           ; the one at work
ex      RMB 1
ey      RMB 1
aimx    RMB 1
aimy    RMB 1

bossx   RMB 1           ; its column of the view, 255: none
bossy   RMB 1
bossv   RMB 1           ; 1 or -1
bosshp  RMB 1
bosst   RMB 1
bossage RMB 1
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
        INC way
        JSR newcols
        JSR events
        JSR fly
        JSR fire
        JSR moveshots
        JSR movefoes
        JSR boss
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
        BITA #K_COLOR
        BEQ lo_2
        JSR extra
        LDAA newk
lo_2    BITA #K_GO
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
        JSR newship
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

nobody  LDX #foes               ; also the shots and bullets, right after them
no_1    CLR 0,X
        INX
        CPX #foe
        BNE no_1
        CLR wleft
        RTS

title   LDD #0
        STD state
        STAA stage
        STAA lives
        LDX #m_title
        JSR message
        BSR setstage
        LDAA #1                 ; hills to look at
        STAA mode
        LDD #0
        STD script
        RTS

newgame LDD #0
        STD score
        LDD #3000
        STD nextup
        LDAA #3
        STAA lives
        LDAA #1
        STAA stage
        BSR setstage
        BSR newship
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

setstage BSR nobody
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
        CLR mode                ; empty space all over the view
        CLR roofn
        CLR roofa
        LDAA #32
        STAA floorn
        STAA floora
        STAA runl
        LDAA way
        STAA newcol
        JMP newcols

; A new ship, without extras, where there is room.
newship LDD #0
        STD speedup             ; and missile
        STD laser               ; and option
        STAA barrier
        STAA cool
        STAA sel
        LDAA #$FE
        STAA shown+2
        LDAA #60
        STAA inv
        LDD #$0800
        STD sx
        LDAB #14
        JSR world
        ABA                     ; the middle between roof and floor
        LSRA
        SUBA #2
        CLRB
        STD sy
        LDX #trail
nw_1    LDAA sx
        LDAB sy
        STD 0,X
        INX
        INX
        CPX #trailp
        BNE nw_1
        CLR trailp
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
        SUBD nextup             ; another ship?
        BCS po_ret
        LDD nextup
        ADDD #3000
        BCS po_ret
        STD nextup
        LDAA lives
        CMPA #5
        BCC po_ret
        INC lives
        LDX #s_up
        JMP sound
po_ret  RTS

; The ship is hit.
hurt    LDAA state
        CMPA #PLAY
        BNE po_ret
        LDAA inv
        BNE po_ret
        LDAA barrier
        BEQ hu_1
        DEC barrier
        LDAA #12
        STAA inv
        LDX #s_ping
        JMP sound
hu_1    DEC lives
        LDAA #DEAD
        LDAB #36
        STD state
        LDAA lives
        BNE hu_2
        LDX #m_over
        JSR message
hu_2    LDX #s_crash
        JMP sound

; C: the marked extra, if it can still be had.
extra   LDAA state
        CMPA #PLAY
        BNE po_ret
        LDAB sel
        BEQ po_ret
        LDX #limits-1
        ABX
        LDAA 0,X
        LDX #speedup-1
        ABX
        CMPA 0,X
        BEQ po_ret
        INC 0,X
        CMPB #5
        BNE xt_1
        STAA 0,X                ; the barrier: all of it at once
xt_1    CLR sel
        LDAA #$FE
        STAA shown+2
        LDX #s_extra
        JMP sound
limits  FCB 3,1,1,2,3

; ------------------------------------------------------------- the world
; Makes columns until there are AHEAD of them, from way on.
newcols LDAA newcol
        SUBA way
        CMPA #AHEAD
        BCS nc_0
        RTS
nc_0    LDAA mode
        CMPA #3
        BNE nc_1
        LDAA roofa              ; blocks: at once
        LDAB floora
        STAA roofn
        STAB floorn
        BRA nc_4
nc_1    LDAA roofn              ; a dot nearer
        CMPA roofa
        BEQ nc_3
        BCS nc_2
        DEC roofn
        BRA nc_3
nc_2    INC roofn
nc_3    LDAA floorn
        CMPA floora
        BEQ nc_4
        BCS nc_3a
        DEC floorn
        BRA nc_4
nc_3a   INC floorn
nc_4    DEC runl
        BNE nc_put
        JSR random              ; another place
        ANDA #15
        ADDA #6
        STAA runl
        LDAA mode
        BNE nc_5
        LDAB #32                ; space
        CLRA
        BRA nc_7
nc_5    JSR random              ; ground from row 21 or lower to 31
        LDAB #11
        MUL
        ADDA #21
        STAA floora
        LDAA mode
        CMPA #1
        BNE nc_6
        LDAA floora             ; hills: from row 17 on
        SUBA #4
        STAA floora
        CLR roofa
        BRA nc_put
nc_6    JSR random
        LDAB #8
        MUL
        INCA
        LDAB floora
        CMPB #23
        BCC nc_7
        LDAB #23
nc_7    STAA roofa
        STAB floora
nc_put  LDAB newcol
        ANDB #127
        PSHB
        LDX #roof
        ABX
        LDAA roofn
        STAA 0,X
        LDAA floorn
        STAA 128,X
        LDX #topbits            ; its picture: 4 bytes
        LDAB roofn
        ABX
        ABX
        LDD 0,X
        STD dots
        LDX #botbits
        LDAB floorn
        SUBB #16
        ABX
        ABX
        LDD 0,X
        STD dots+2
        JSR random              ; now and then a star, where there is room
        CMPA #24
        BCC nc_9
        JSR random
        ANDA #31
        INCA
        CMPA floorn
        BCC nc_9
        DECA
        CMPA roofn
        BLS nc_9
        TAB
        ANDB #7
        LDX #bits
        ABX
        LDAB 0,X
        PSHB
        TAB
        LSRB
        LSRB
        LSRB
        LDX #dots
        ABX
        PULA
        ORAA 0,X
        STAA 0,X
nc_9    PULB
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

; ------------------------------------------------------------- what comes
events  LDAA state
        CMPA #PLAY
        BEQ ev_0
ev_ret  RTS
ev_0    LDAA wleft              ; the rest of a formation
        BEQ ev_1
        DEC wtime
        BNE ev_1
        LDAA wgap
        STAA wtime
        DEC wleft
        LDAA wkind
        JSR newfoe
ev_1    LDX script
        BEQ ev_ret
        DEC wait4
        BNE ev_ret
        LDD 1,X                 ; kind, and row or number
        STAA wkind
        STAB wrow
        LDAA 3,X                ; until the next one
        STAA wait4
        INX
        INX
        INX
        STX script
        LDAA wkind
        CMPA #BOSS
        BEQ ev_boss
        BITA #MODE
        BEQ ev_2
        STAB mode
        RTS
ev_2    LDX #counts-2           ; a formation, or one
        LDAB wkind
        ABX
        ABX
        LDD 0,X
        STAA wleft
        STAB wgap
        LDAB #1
        STAB wtime
        LDAA wkind
        CMPA #FAN
        BNE ev_3
        CLR wkills
        INC waveno
ev_3    RTS
ev_boss LDD #0
        STD script
        LDD #VIEW*256+6
        STD bossx               ; and bossy
        LDAA #1
        STAA bossv
        LDAA rank
        ASLA
        ADDA #14
        STAA bosshp
        LDAA #30
        STAA bosst
        CLR bossage
        LDX #s_boss
        JMP sound
counts  FCB 4,6, 3,16, 1,1, 1,1, 1,1, 3,12, 1,1

; A foe of kind A comes in at the right.
newfoe  LDX #foes
        LDAB KIND,X
        BEQ nf_1
nf_0    LDAB #ELEN
        ABX
        CPX #foes+NFOES*ELEN
        BEQ nf_ret
        LDAB KIND,X
        BNE nf_0
nf_1    STAA KIND,X
        LDAB #1
        CMPA #CHASER
        BNE nf_2
        INCB
nf_2    STAB HP,X
        LDAB waveno
        STAB WAVE,X
        CLR AGE,X
        CMPA #GUN
        BEQ nf_3
        CMPA #ROOFGUN
        BEQ nf_3
        CMPA #WALKER
        BNE nf_4
nf_3    BSR random2
        ANDA #31
        STAA AGE,X
nf_4    LDD #RIGHT*256
        STD EX,X
        LDAA wrow
        LDAB KIND,X
        CMPB #DASHER            ; these come at the ship
        BNE nf_5
        LDAA sy
nf_5    STAA EB,X
        CLRB
        STD EY,X
        LDAB KIND,X
        CMPB #ROOFGUN
        BEQ nf_6
        CMPB #GUN
        BNE nf_ret
        LDAB #VIEW+4
        JSR world
        SUBB #6
        STAB EY,X
nf_ret  RTS
nf_6    LDAB #VIEW+4
        JSR world
        STAA EY,X
        RTS
random2 PSHX
        JSR random
        PULX
        RTS

; ------------------------------------------------------------- the ship
fly     LDAA state
        CMPA #PLAY
        BNE nf_ret
        LDX #speeds
        LDAB speedup
        ABX
        ABX
        LDD 0,X
        STD vel
        LDAA keys
        ANDA #K_UP+K_DOWN+K_LEFT+K_RIGHT
        BEQ fl_5
        BITA #K_UP
        BEQ fl_1
        LDD sy
        SUBD vel
        BCC fl_0
        LDD #0
fl_0    STD sy
fl_1    LDAA keys
        BITA #K_DOWN
        BEQ fl_2
        LDD sy
        ADDD vel
        CMPA #27
        BCS fl_1a
        LDD #27*256
fl_1a   STD sy
fl_2    LDAA keys
        BITA #K_LEFT
        BEQ fl_3
        LDD sx
        SUBD vel
        CMPA #60                ; also if below 0
        BCS fl_2a
        LDD #0
fl_2a   STD sx
fl_3    LDAA keys
        BITA #K_RIGHT
        BEQ fl_4
        LDD sx
        ADDD vel
        CMPA #50                ; not into the big ship
        BCS fl_3a
        LDD #50*256
fl_3a   STD sx
fl_4    LDAB trailp             ; the options come after it
        INCB
        ANDB #15
        STAB trailp
        LDX #trail
        ABX
        ABX
        LDAA sx
        LDAB sy
        STD 0,X
fl_5    LDAB sx                 ; against the world?
        ADDB #2
        BSR against
        LDAB sx
        ADDB #8
against JSR world
        DECA
        CMPA sy
        BGT ag_hit
        SUBB #4
        CMPB sy
        BCC ag_ret
ag_hit  JMP hurt
ag_ret  RTS
speeds  FDB $00E0,$0140,$01A0,$0200

; Where option A (1 or 2) is: column in A, row in B.
where   LDAB #6
        MUL
        NEGB
        ADDB trailp
        ANDB #15
        LDX #trail
        ABX
        ABX
        LDD 0,X
        RTS

; ------------------------------------------------------------- its shots
fire    LDAA state
        CMPA #PLAY
        BNE ag_ret
        LDAA cool
        BEQ fr_1
        DEC cool
        RTS
fr_1    LDAA keys
        BITA #K_GO
        BEQ ag_ret
        LDAA #5
        STAA cool
        LDAA sx
        LDAB sy
        ADDD #11*256+3
        BSR newshot
        LDAA option
        BEQ fr_3
        STAA cntr
fr_2    LDAA cntr
        BSR where
        ADDD #4*256+2
        BSR newshot
        DEC cntr
        BNE fr_2
fr_3    LDAA missile
        BEQ fr_4
        LDX #shots+NSHOTS*SLEN
        LDAA SK,X
        BNE fr_4
        LDAA sx
        LDAB sy
        ADDD #4*256+5
        STD SX,X
        LDAA #MISSILE
        STAA SK,X
fr_4    LDX sndp                ; only if nothing else sounds
        BNE ag_ret
        LDAA sndon
        BNE ag_ret
        LDX #s_shot
        LDAA laser
        BEQ fr_5
        LDX #s_laser
fr_5    JMP sound

; A shot at column A, row B.
newshot STD dx
        LDX #shots
        LDAB #SLEN
ns_1    LDAA SK,X
        BEQ ns_2
        ABX
        CPX #shots+NSHOTS*SLEN
        BNE ns_1
        RTS
ns_2    LDAA laser
        INCA
        STAA SK,X
        LDD dx
        STD SX,X
ns_ret  RTS

moveshots LDX #shots
ms_1    LDAA SK,X
        BEQ ms_next
        CMPA #MISSILE
        BEQ ms_mis
        LDAB #5
        CMPA #SHOT
        BEQ ms_2
        LDAB #7
ms_2    ADDB SX,X
        CMPB #VIEW-2
        BCC ms_free
        STAB SX,X
        ADDB #2
        JSR world
        CMPA SY,X               ; into the roof or the ground
        BHI ms_free
        CMPB SY,X
        BLS ms_free
        BRA ms_next
ms_mis  LDAB SX,X
        ADDB #2
        CMPB #VIEW-4
        BCC ms_free
        STAB SX,X
        INCB
        INCB
        JSR world
        SUBB #2                 ; the row on the ground
        CMPB SY,X
        BHI ms_3
        BEQ ms_next
        ADDB #4                 ; a wall?
        CMPB SY,X
        BCS ms_free
        SUBB #4
        STAB SY,X
        BRA ms_next
ms_3    INC SY,X
        LDAA SY,X
        CMPA #30
        BCS ms_next
ms_free CLR SK,X
ms_next LDAB #SLEN
        ABX
        CPX #shots+ALLSHOT
        BNE ms_1
        RTS

; ------------------------------------------------------------- the foes
movefoes LDX #foes
mf_1    LDAB KIND,X
        BEQ mf_2
        STX foe
        LDX #moves-2
        ABX
        ABX
        LDX 0,X
        JSR 0,X
        BSR meet
        LDX foe
mf_2    LDAB #ELEN
        ABX
        CPX #foes+NFOES*ELEN
        BNE mf_1
        RTS
moves   FDB mvfan,mvchase,mvgun,mvgun,mvwalk,mvdash,mvcarry,mvcaps,mvbang

; Against the ship and its shots; and out of the view.
meet    LDX foe
        LDAA KIND,X
        BNE far_1
        JMP ns_ret
far_1
        CMPA #BANG
        BNE far_2
        JMP mt_out
far_2
        LDAA EX,X
        STAA ex
        LDAA EY,X
        STAA ey
        LDAA ex                 ; the ship: 7 x 3 dots of it count
        SUBA sx
        SUBA #OFFX-6
        CMPA #15
        BCC mt_far
        LDAA ey
        SUBA sy
        ADDA #4
        CMPA #8
        BCC mt_far
        LDAA KIND,X
        CMPA #CAPSULE
        BEQ mt_caps
        LDAA state
        CMPA #PLAY
        BNE mt_far
        LDAA inv
        BNE mt_far
        JSR hurt
        LDX foe
        BRA mt_kill
mt_far  LDAA KIND,X
        CMPA #CAPSULE
        BEQ mt_out
        LDX #shots              ; the shots
mt_1    LDAB SK,X
        BEQ mt_next
        LDAA SX,X
        ADDA #OFFX
        SUBA ex
        CMPB #LASER
        BEQ mt_las
        ADDA #3
        CMPA #11
        BRA mt_2
mt_las  ADDA #12
        CMPA #20
mt_2    BCC mt_next
        LDAA SY,X
        SUBA ey
        INCA
        CMPA #8
        BCC mt_next
        CMPB #LASER             ; a laser goes on
        BEQ mt_hit
        CLR SK,X
mt_hit  LDX foe
        DEC HP,X
        BEQ mt_kill
        LDX #s_ping
        JSR sound
        BRA mt_out
mt_next LDAB #SLEN
        ABX
        CPX #shots+ALLSHOT
        BNE mt_1
mt_out  LDX foe
        LDAA EX,X
        CMPA #24
        BCC mt_ret
        CLR KIND,X
mt_ret  RTS

mt_caps LDAA state
        CMPA #PLAY
        BNE mt_out
        CLR KIND,X
        LDAB sel                ; the next extra
        INCB
        CMPB #6
        BNE mt_c1
        LDAB #1
mt_c1   STAB sel
        LDAA #$FE
        STAA shown+2
        LDX #s_caps
        JSR sound
        LDD #50
        JMP points

mt_kill LDAB KIND,X             ; it blows up, or leaves a capsule
        LDAA #BANG
        CMPB #CARRIER
        BEQ mt_k2
        CMPB #FAN
        BNE mt_k3
        LDAB WAVE,X
        CMPB waveno
        BNE mt_k1
        LDAB wkills
        INCB
        STAB wkills
        CMPB #4                 ; the last of a whole formation
        BEQ mt_k2
mt_k1   LDAB #FAN
        BRA mt_k3
mt_k2   LDAA #CAPSULE
mt_k3   STAA KIND,X
        CLR AGE,X
        LDX #values-1
        ABX
        LDAB 0,X
        CLRA
        JSR points
        LDX #s_bang
        JMP sound
values  FCB 10,20,30,30,30,20,20,20,20

left    LDX foe                 ; it goes D to the left
        STD force
        LDD EX,X
        SUBD force
        STD EX,X
        RTS

mvcarry LDD #$00E0
        BSR left
        LDAB AGE,X
        LSRB
        BRA mv_sin
mvfan   LDD #$01A0
        BSR left
        LDAB AGE,X
mv_sin  INC AGE,X
        ANDB #31
        LDX #sines
        ABX
        LDAA 0,X
        LDX foe
        ADDA EB,X
        STAA EY,X
        LDAA AGE,X              ; from the second stage on some of them shoot
        CMPA #14
        BNE mv_ret
        LDAA rank
        ASLA
        ASLA
        ASLA
        STAA cntr
        JSR random
        ANDA #127
        SUBA #8
        BCS mv_ret
        CMPA cntr
        BCC mv_ret
        LDAA rank
        CMPA #2
        BCS mv_ret
        JMP shoot
mv_ret  RTS

mvchase LDD #$0140
        BSR left
        INC AGE,X
        LDAA EY,X
        CMPA sy
        BEQ mc_2
        BCS mc_1
        LDD EY,X
        SUBD #$0080
        STD EY,X
        BRA mc_2
mc_1    LDD EY,X
        ADDD #$0080
        STD EY,X
mc_2    LDAA AGE,X
        CMPA #24
        BEQ shoot
        RTS

mvwalk  LDD #$0180
        JSR left
        LDAA EX,X               ; along the ground
        SUBA #OFFX-4
        CMPA #VIEW+8
        BCC mg_1
        TAB
        JSR world
        SUBB #6
        STAB EY,X
        BRA mg_1

mvdash  LDD #$0380
        JMP left

mvcaps  LDD #$0100
        JMP left

mvbang  LDD #$0100
        JSR left
        INC AGE,X
        LDAA AGE,X
        CMPA #6
        BNE mb_ret
        CLR KIND,X
mb_ret  RTS

mvgun   LDD #$0100
        JSR left
mg_1    INC AGE,X               ; shoots every now and then
        LDAA rank
        ASLA
        NEGA
        ADDA #52
        CMPA AGE,X
        BHI mb_ret
        CLR AGE,X

; Foe X shoots at the ship, if that is far enough to the left.
shoot   LDAA EX,X
        LDAB EY,X
        ADDB #2
; The same from A (+ OFFX), B.
shootat STD aimx                ; and aimy
        LDAB state
        CMPB #PLAY
        BNE mb_ret
        SUBA #OFFX+12
        BCS mb_ret
        CMPA #VIEW-14           ; not yet in the view
        BCC mb_ret
        SUBA sx
        BCS mb_ret
        STAA cntr               ; how far
        LDX #bullets
        LDAB #BLEN
sh_a    LDAA BX,X
        BEQ sh_b
        ABX
        CPX #bullets+NBULLS*BLEN
        BNE sh_a
        RTS
sh_b    LDAA rank
        LDAB #10
        MUL
        ADDD #$0130
        STD force
        LDD #0
        SUBD force
        STD BVX,X
        LDAA aimx
        CLRB
        STD BX,X
        LDAA aimy
        STD BY,X
        LDAA sy                 ; how far up or down
        ADDA #2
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
        ADDA #2
        CMPA aimy
        BCC sh_e
        LDD #0
        SUBD BVY,X
        STD BVY,X
sh_e    RTS

movebull LDX #bullets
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
        LDAB BX,X
        SUBB #OFFX
        JSR world
        CMPA BY,X
        BHI mu_free
        CMPB BY,X
        BLS mu_free
        LDAA BX,X               ; the ship?
        SUBA #OFFX+1
        SUBA sx
        BCS mu_next
        CMPA #8
        BCC mu_next
        LDAA BY,X
        SUBA sy
        CMPA #4
        BCC mu_next
        LDAA state
        CMPA #PLAY
        BNE mu_next
        PSHX
        JSR hurt
        PULX
mu_free CLR BX,X
mu_next LDAB #BLEN
        ABX
        CPX #bullets+NBULLS*BLEN
        BNE mu_1
        RTS

; ------------------------------------------------- the big ship at the end
boss    LDAA bossx
        CMPA #255
        BEQ sh_e
        LDAB state
        CMPB #CLEARED
        BNE bo_0
        RTS
bo_0    CMPA #63                ; comes in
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
        BNE far_3
        JMP bo_gone
far_3
bo_4    DEC bosst
        BNE bo_6
        LDAA rank
        ASLA
        NEGA
        ADDA #38
        STAA bosst
        LDAA #63+OFFX           ; three at a time
        LDAB bossy
        ADDB #3
        JSR shootat
        LDAA #63+OFFX
        LDAB bossy
        ADDB #14
        JSR shootat
        LDAA rank
        CMPA #3
        BCS bo_6
        LDAA #63+OFFX
        LDAB bossy
        ADDB #9
        JSR shootat
bo_6    LDX #shots              ; what hits it
bo_7    LDAA SK,X
        BEQ bo_next
        LDAB SX,X
        CMPA #LASER
        BNE bo_7a
        ADDB #9
bo_7a   ADDB #3
        CMPB #63+2
        BCS bo_next
        LDAA SY,X
        SUBA bossy
        BCS bo_next
        CMPA #19
        BCC bo_next
        SUBA #7
        CMPA #5
        BCS bo_core
        CMPB #63+5
        BCS bo_next
        CLR SK,X                ; its hull does not mind
bo_next LDAB #SLEN
        ABX
        CPX #shots+ALLSHOT
        BNE bo_7
bo_ret  RTS
bo_core CMPB #63+10
        BCS bo_next
        CLR SK,X
        PSHX
        LDX #s_ping
        JSR sound
        PULX
        LDAA state
        CMPA #PLAY
        BNE bo_next
        DEC bosshp
        BNE bo_next
        LDD #1000
        JSR points
        BRA bo_end
bo_gone DEC bossage
        LDAA state
        CMPA #PLAY
        BEQ far_4
        JMP bo_4
far_4
        LDAA #255
        STAA bossx
bo_end  LDX #m_done
        JSR message
        LDAB stage
        CLRA
        LDX #line+6
        JSR dec2
        LDX #bullets            ; and all its bullets
bo_8    CLR 0,X
        INX
        CPX #foe
        BNE bo_8
        LDAA #CLEARED
        LDAB #70
        STD state
        LDX #s_done
        JMP sound

; ------------------------------------------------------------- figures
; The big ship takes long to draw, so its part of the picture is kept, for when
; it has not moved. There are no stars around it.
bigship LDAB state
        CMPB #CLEARED
        BEQ bs_ret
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
        LDAA bossy
        LDAB #13
        JSR figure
        LDAA bossx
        STAA postx
        LDAA bossy
        ADDA #8
        LDAB #14
        JSR figure
        LDAA bossx
        STAA postx
        LDAA bossy
        ADDA #16
        LDAB #15
        JSR figure
        LDAA bossx
        CMPA #63
        BNE bs_ret
        JMP keep
bs_ret  RTS
bs_old  JMP keep+KEEPLEN

        INCLUDE "../lib/keep.asm"

figs    JSR bigship
        LDX #foes
fi_1    LDAB KIND,X
        BEQ fi_2
        PSHX
        LDAA EX,X
        SUBA #OFFX
        STAA postx
        LDAA EY,X
        CMPB #BANG
        BNE fi_1a
        LDAB AGE,X
        LSRB
        LSRB
        ADDB #BANG
fi_1a   JSR figure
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
        ADDB #BANG
        JSR figure
        DEC cntr
        BNE fi_b
fi_4    LDAA state
        BEQ fi_shots
        CMPA #OVER
        BEQ fi_shots
        CMPA #DEAD
        BNE fi_5
        LDAA timer              ; the ship blows up
        CMPA #16
        BCS fi_shots
        LDAA sx
        INCA
        STAA postx
        LDAB timer
        LSRB
        LSRB
        ANDB #1
        ADDB #BANG
        LDAA sy
        JSR figure
        BRA fi_shots
fi_5    LDAA option
        BEQ fi_6
        STAA cntr
fi_5a   LDAA cntr
        JSR where
        STAA postx
        TBA
        LDAB #11
        JSR figure
        DEC cntr
        BNE fi_5a
fi_6    LDAA inv
        BITA #4
        BNE fi_7
        LDAA sx
        STAA postx
        LDAA sy
        CLRB
        JSR figure
fi_7    LDAA barrier
        BEQ fi_shots
        LDAA sx
        ADDA #11
        STAA postx
        LDAA sy
        BEQ fi_7a
        DECA
fi_7a   LDAB #12
        JSR figure
fi_shots LDX #shots
fi_8    LDAB SK,X
        BEQ fi_9
        PSHX
        LDAA #4
        CMPB #LASER
        BNE fi_8a
        LDAA #13
fi_8a   STAA dashn
        LDD SX,X
        BSR dash
        PULX
        LDAA SK,X
        CMPA #MISSILE
        BNE fi_9
        PSHX
        LDAA #2
        STAA dashn
        LDD SX,X
        INCB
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
m_title FCB "    NOVA   PRESS SPACE"
m_space FCB " PRESS SPACE TO START "
m_stage FCB "STAGE 00   GET READY  "
m_done  FCB "STAGE 00   CLEARED    "
m_over  FCB "       GAME OVER      "
m_score FCB "SCORE 00000 BEST 00000"

; ---------------------------------------------------------------- sound
s_shot  FDB 260,30,380,30,0,0
s_laser FDB 180,40,220,40,0,0
s_ping  FDB 150,40,0,0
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
        LDD #$3E1C
        STD 0,X
        LDD #$0800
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
pa_9    LDAB cntr
        LDX #limits
        ABX
        LDAA 0,X
        LDX #speedup
        ABX
        CMPA 0,X
        BNE pa_10
        LDAA #' '
        BRA pa_11
pa_10   LDX #names
        ABX
        LDAA 0,X
pa_11   LDX #ptext
        ABX
        STAA 0,X
        INC cntr
        LDAA cntr
        CMPA #5
        BNE pa_9
        BSR pa_put
        LDAB sel                ; a line under the marked one
        BEQ pa_send
        DECB
        ASLB
        ASLB
        LDX #digits
        ABX
        LDAA #3
pa_12   PSHA
        LDAA 0,X
        ORAA #$C0
        STAA 0,X
        PULA
        INX
        DECA
        BNE pa_12
        BRA pa_send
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
names   FCB "SMLOB"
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
stage1  FCB 30,FAN,4,      60,FAN,14,     50,CARRIER,10, 40,CHASER,4,  60,FAN,8
        FCB 20,MODE,1,     50,GUN,0,      40,FAN,2,      30,GUN,0,     40,WALKER,0
        FCB 40,CARRIER,4,  30,GUN,0,      30,DASHER,0,   40,GUN,0,     30,FAN,3
        FCB 40,WALKER,0,   20,GUN,0,      30,CHASER,6,   50,WALKER,0,  20,CARRIER,6
        FCB 10,MODE,0,     50,FAN,12,     60,DASHER,0,   60,FAN,4,     70,BOSS,0
stage2  FCB 20,CHASER,20,  50,FAN,10,     20,MODE,2,     50,GUN,0,     20,ROOFGUN,0
        FCB 40,CARRIER,9,  30,WALKER,0,   20,GUN,0,      20,ROOFGUN,0, 30,FAN,9
        FCB 50,GUN,0,      15,WALKER,0,   30,DASHER,0,   40,ROOFGUN,0, 20,GUN,0
        FCB 30,CARRIER,9,  30,CHASER,14,  50,ROOFGUN,0,  15,GUN,0,     40,WALKER,0
        FCB 20,WALKER,0,   10,MODE,0,     50,FAN,4,      40,FAN,14,    50,DASHER,0
        FCB 60,CARRIER,8,  60,BOSS,0
stage3  FCB 20,DASHER,0,   50,FAN,6,      30,CARRIER,12, 10,MODE,3,    60,GUN,0
        FCB 30,ROOFGUN,0,  30,FAN,9,      50,GUN,0,      30,DASHER,0,  40,ROOFGUN,0
        FCB 30,CARRIER,9,  30,GUN,0,      20,CHASER,14,  50,GUN,0,     10,MODE,1
        FCB 40,WALKER,0,   20,WALKER,0,   20,CHASER,4,   50,FAN,4,     40,GUN,0
        FCB 20,WALKER,0,   10,MODE,0,     50,DASHER,0,   40,FAN,14,    40,DASHER,0
        FCB 50,CARRIER,8,  60,BOSS,0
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
