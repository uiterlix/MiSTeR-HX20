; PACMAN for the Epson HX-20 with its external display, in colour graphics
; (SCREEN 0,1). HD6301 machine code, called from BASIC (see make.py).
;
; The display hangs on the 38400 baud serial port. A line takes 7 ms to send
; and a dot 6, so what matters is how few are needed. Whatever moves is drawn
; twice in memory, as it was and as it will be, in a window of at most 9 x 8
; dots, and only the runs of dots that differ are sent.
;
; Screen: 128 x 64 dots. The maze has 11 x 9 cells of 8 x 7 dots, with walls of
; one dot between them; the figures are 5 x 4 dots and move half a cell at a
; time. Colours of set 0: green walls on blue, yellow for Pac-Man, red and
; green for the ghosts. C gives set 1.

DISP    EQU $FF5E       ; ROM: display command, X = command block
KSC     EQU $20         ; keyboard columns, low = selected
KRTN07  EQU $22         ; keyboard rows 0-7, low = pressed
KRTN89  EQU $28         ; bit 1: row 9 (SHIFT in column 5)
FRC     EQU $09         ; free-running counter, 614.4 kHz

; Times in units of 256 counts, 0.417 ms
TURN    EQU 430         ; at least, for a half step of Pac-Man: 179 ms

W       EQU 11          ; cells
H       EQU 9
BG      EQU 2           ; colours: background, walls, Pac-Man, ghosts
WALL    EQU 0
PAC     EQU 1
RED     EQU 3
PX      EQU 92          ; the panel

K_UP    EQU $01         ; the four directions in the order of the exits
K_LEFT  EQU $02
K_DOWN  EQU $04
K_RIGHT EQU $08
K_GO    EQU $10
K_PAUSE EQU $20
K_QUIT  EQU $40
K_COLOR EQU $80

; What moves: Pac-Man and three ghosts, a record each.
CX      EQU 0           ; cell
CY      EQU 1
DIR     EQU 2           ; 0 up, 1 left, 2 down, 3 right
HALF    EQU 3           ; 1: between that cell and the next one
SX      EQU 4           ; screen place of the figure
SY      EQU 5
SPR     EQU 6           ; which figure
VIS     EQU 7           ; on the screen
MODE    EQU 8           ; ghosts: see below
ACC     EQU 9           ; ghosts: part of a step saved up
WAIT    EQU 10          ; ghosts: turns to stay in the house
RECORD  EQU 11
G_WAIT  EQU 0           ; in the house
G_OUT   EQU 1           ; leaving it
G_HUNT  EQU 2
G_FLEE  EQU 3           ; Pac-Man has eaten a power pill
G_EYES  EQU 4           ; eaten, on the way home
EYES    EQU 10          ; its figures
FLEES   EQU 11

        ORG $0A40
        JMP start

; ------------------------------------------------------------------ data
; Display command block. The ROM puts its header in the four bytes before it
; and overwrites the first byte, so that is set for every command.
        RMB 4
pk      RMB 14
failed  RMB 1           ; a command failed: BREAK, or no display any more

lastt   RMB 2           ; clock: FRC at the last look, and the time
clock   RMB 2
scant   RMB 2           ; when the keys were last looked at
turnt   RMB 2           ; start of the turn
seed    RMB 2

keys    RMB 1           ; keys down now
newk    RMB 1           ; keys that went down since the last look
held    RMB 1           ; the same two while they are being collected
hits    RMB 1
scan    RMB 1
shift   RMB 1
want    RMB 1           ; direction asked for

ents    RMB 44          ; the four records
me      RMB 2           ; the one that moves
nx      RMB 1           ; its new place, figure, on the screen or not
ny      RMB 1
nspr    RMB 1
nvis    RMB 1
wx      RMB 1           ; window: place and size
wy      RMB 1
ww      RMB 1
wh      RMB 1
buf     RMB 2           ; the window's dots that are being drawn
brow    RMB 1
bcol    RMB 1
sprite  RMB 2
cnt     RMB 1
cnt2    RMB 1
pcx     RMB 1           ; cell of a pill
pcy     RMB 1
eat     RMB 2           ; pill to take away, 0: none
row     RMB 1           ; comparing the two pictures
bix     RMB 1
bend    RMB 1
blast   RMB 1

tx      RMB 1           ; a ghost chooses: target, way, best way
ty      RMB 1
best    RMB 1
bestd   RMB 1
way     RMB 1
back    RMB 1
open    RMB 1
gno     RMB 1

pills   RMB 1           ; left in the maze
flee    RMB 1           ; turns the ghosts still flee
prize   RMB 1           ; ghosts eaten in that time
phase   RMB 1           ; turns until the ghosts change between hunting
hunt    RMB 1           ; and going to their corners
speed   RMB 1
dead    RMB 1
lives   RMB 1
level   RMB 1           ; binary, from 1
levbcd  RMB 1
score   RMB 3           ; BCD
high    FCB 0,0,0
chomp   RMB 1
unshown RMB 1           ; pills until the score is shown

        INCLUDE "../lib/sound.asm"
        INCLUDE "draw.asm"

; ------------------------------------------------------------ start, end
start   CLR failed
        LDD #$1234
        STD seed
        CLR hits
        CLR held
        JSR sndinit
        LDD #$3000              ; commands go to device $30
        STD pk+1
        LDAA #$84
        JSR send
        LDAA #$85               ; initialise the display
        JSR send
        LDD #$0001              ; no text, colour graphics, background
        STD pk+1
        LDAA #BG
        STAA pk+3
        LDAA #$93
        JSR send
        CLR set

game    JSR newgame
        JSR drawall
        LDX #t_press
        JSR message
        JSR waitgo
        BCS quit
        LDD FRC                 ; when the key came is pure chance
        ADDD seed
        STD seed
g_life  LDX #t_ready
        JSR message
        LDX #s_start
        JSR sound
        LDD #3000
        JSR delay
        JSR nomess
        JSR play
        LDAA failed
        BNE quit
        LDAA newk
        BITA #K_QUIT
        BNE quit
        LDAA pills
        BNE g_dead
        JSR nextlev
        BRA g_life
g_dead  JSR die
        DEC lives
        BEQ g_over
        JSR showlife
        JSR places
        JSR showall
        BRA g_life
g_over  JSR showlife
        JSR showscor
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
        LDAA #$85               ; back to an empty text screen
        JSR send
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
        BITA #K_GO
        BEQ waitgo
        CLC
        RTS
wg_quit SEC
        RTS

; Waits D units of 0.417 ms.
delay   ADDD clock
        STD turnt
de1     JSR getkeys
        LDAA failed
        BNE de2
        LDD clock
        SUBD turnt
        BMI de1
de2     RTS

; ------------------------------------------------- a new game, a new maze
newgame CLRA
        CLRB
        STD score
        STAA score+2
        LDAA #1
        STAA level
        STAA levbcd
        LDAA #3
        STAA lives
        LDAA speeds
        STAA speed
        LDAA #5
        STAA unshown
newmaze LDX #pill               ; a pill in every cell
        LDAA #1
        LDAB #W*H
nm1     STAA 0,X
        INX
        DECB
        BNE nm1
        LDX #pill
        CLR 4*W+4,X             ; but not in the house
        CLR 4*W+5,X
        CLR 4*W+6,X
        CLR 7*W+5,X             ; and where Pac-Man starts
        INCA
        STAA 1*W,X              ; four power pills
        STAA 1*W+10,X
        STAA 7*W,X
        STAA 7*W+10,X
        LDAA #W*H-4
        STAA pills

; Everybody to his place.
places  LDX #startat
        STX sprite
        LDX #ents
        LDAA #4
        STAA cnt
pq1     LDAB #RECORD
pq2     PSHX
        LDX sprite
        LDAA 0,X
        INX
        STX sprite
        PULX
        STAA 0,X
        INX
        DECB
        BNE pq2
        DEC cnt
        BNE pq1
        CLR flee
        CLR hunt
        LDAA #30
        STAA phase
        CLR dead
        LDAA #1
        STAA want
        RTS
;           cell dir half place  figure on mode acc wait
startat FCB 5,7, 1,0, 42,51, 0,1, 0,0,0
        FCB 5,3, 1,0, 42,23, 6,1, G_HUNT,0,0
        FCB 5,4, 0,0, 42,30, 7,1, G_WAIT,85,14     ; acc: they move in different
        FCB 4,4, 3,0, 34,30, 8,1, G_WAIT,170,45    ; turns, which spreads the work

; The maze is empty: the colours flash, the next one is faster.
nextlev LDX #s_level
        JSR sound
        LDAA #6
nl1     PSHA
        LDAA set
        EORA #1
        JSR setcol
        LDD #500
        JSR delay
        PULA
        DECA
        BNE nl1
        LDAA level
        CMPA #99
        BEQ nl2
        INC level
        LDAA levbcd
        ADDA #1
        DAA
        STAA levbcd
nl2     LDAB level
        CMPB #7
        BCS nl3
        LDAB #7
nl3     LDX #speeds-1
        ABX
        LDAA 0,X
        STAA speed
        JSR newmaze
        JMP drawall

die     LDX #s_die
        JSR sound
        LDD #1000
        JSR delay
        LDX #ents+RECORD        ; the ghosts go
        LDAA #3
dy1     PSHA
        PSHX
        JSR hide
        PULX
        PULA
        LDAB #RECORD
        ABX
        DECA
        BNE dy1
        LDAB #1                 ; Pac-Man opens wide, shrinks, and goes
dy2     PSHB
        LDX #ents
        STX me
        LDD SX,X
        STD nx
        PULB
        PSHB
        STAB nspr
        LDAA #1
        STAA nvis
        JSR update
        LDD #600
        JSR delay
        PULB
        ADDB #4
        CMPB #9
        BNE dy2
        LDX #ents
        JSR hide
        LDD #1200
        JMP delay

; ------------------------------------------------------------- the game
; Turn after turn, until the maze is empty, Pac-Man is caught or Q comes.
play    LDD clock
        STD turnt
p_loop  JSR pacstep
        LDAA pills
        BEQ p_end
        LDX #ents+RECORD
        LDAA #1
p_ghost STAA gno
        STX me
        JSR ghost
        LDX me
        LDAB #RECORD
        ABX
        LDAA gno
        INCA
        CMPA #4
        BNE p_ghost
        LDAA dead
        BNE p_end
        JSR timers
p_wait  JSR getkeys
        LDAA failed
        BNE p_end
        LDAA newk
        BITA #K_QUIT
        BNE p_end
        BITA #K_PAUSE
        BEQ p_1
        JSR pause
        BRA play
p_1     ANDA #$0F               ; a direction key
        BEQ p_2
        LDAB #$FF
p_bit   INCB
        LSRA
        BCC p_bit
        STAB want
p_2     LDD clock
        SUBD turnt
        SUBD #TURN
        BMI p_wait
        LDD clock
        STD turnt
        BRA p_loop
p_end   RTS

pause   LDX #t_pause
        JSR message
pa1     JSR getkeys
        LDAA failed
        BNE pa2
        LDAA newk
        BITA #K_PAUSE|K_QUIT|K_GO
        BEQ pa1
        ANDA #K_QUIT
        BNE pa2
        JSR nomess
        CLR newk
pa2     RTS

; The time the ghosts flee; else hunting (90 turns) and corners (30).
timers  LDAA flee
        BEQ ti1
        DECA
        STAA flee
        BNE ti_ret
        LDX #ents+RECORD        ; over: those that still flee hunt again
        LDAB #3
ti0     LDAA MODE,X
        CMPA #G_FLEE
        BNE ti00
        LDAA #G_HUNT
        STAA MODE,X
ti00    PSHB
        LDAB #RECORD
        ABX
        PULB
        DECB
        BNE ti0
ti_ret  RTS
ti1     DEC phase
        BNE ti_ret
        LDAA #90
        LDAB hunt
        EORB #1
        STAB hunt
        BNE ti2
        LDAA #30
ti2     STAA phase
        RTS

; --------------------------------------------------------------- Pac-Man
; Half a step. In a cell he takes the way asked for if it is open, else goes
; on; between two cells he can only turn round.
pacstep LDX #ents
        STX me
        LDAA HALF,X
        BNE pa_half
        JSR ways
        LDAB want
        JSR isopen
        BNE pa_go
        LDX me
        LDAB DIR,X
        JSR isopen
        BNE pa_go
        LDX me                  ; against a wall: mouth shut
        LDD SX,X
        STD nx
        CLR nspr
        LDAA #1
        STAA nvis
        JMP update
pa_go   LDX me
        STAB DIR,X
        INCB                    ; figures 1-4: mouth open
        STAB nspr
        JSR leave
        JSR update
        JMP caught
pa_half LDAA want
        EORA #2
        CMPA DIR,X
        BNE pa_on
        PSHA                    ; round: he comes from the other cell
        JSR next
        LDX me
        STD CX,X
        PULA
        EORA #2
        STAA DIR,X
pa_on   JSR arrive
        CLR nspr
        LDX me                  ; is there a pill?
        LDD CX,X
        JSR cell
        LDX #pill
        ABX
        LDAA 0,X
        BEQ pa_none
        STX eat
        DEC pills
        DECA
        BNE pa_power
        LDD #$0010
        JSR addscore
        LDAA sndon              ; two sounds in turn, if it is quiet
        BNE pa_eat
        LDX #s_chomp
        COM chomp
        BEQ pa_c1
        LDX #s_chomp2
pa_c1   JSR sound
        BRA pa_eat
pa_power LDD #$0050
        JSR addscore
        LDX #s_power
        JSR sound
        CLR prize
        LDAB level
        CMPB #7
        BCS pa_p1
        LDAB #7
pa_p1   LDX #fleefor-1
        ABX
        LDAA 0,X
        STAA flee
        LDX #ents+RECORD
        LDAB #3
pa_p2   LDAA MODE,X
        CMPA #G_HUNT
        BNE pa_p3
        LDAA #G_FLEE
        STAA MODE,X
pa_p3   PSHB
        LDAB #RECORD
        ABX
        PULB
        DECB
        BNE pa_p2
pa_eat  JSR update
        DEC unshown             ; the digits take time: every fifth pill
        BNE caught
        LDAA #5
        STAA unshown
        JSR showscor
        BRA caught
pa_none JSR update

; Does Pac-Man touch a ghost? It eats him, or he eats it if it flees.
caught  LDX #ents+RECORD
        LDAA #3
        STAA cnt2
ca1     LDAA VIS,X
        ANDA ents+VIS
        BEQ ca_no
        LDAA MODE,X
        BEQ ca_no
        CMPA #G_EYES
        BEQ ca_no
        LDAA SX,X
        SUBA ents+SX
        ADDA #3                 ; -3 to 3
        CMPA #7
        BCC ca_no
        LDAA SY,X
        SUBA ents+SY
        ADDA #3
        CMPA #7
        BCC ca_no
        LDAA MODE,X
        CMPA #G_FLEE
        BEQ ca_eat
        INC dead
        RTS
ca_eat  LDAA #G_EYES
        STAA MODE,X
        PSHX
        LDX me
        STX sprite
        PULX
        STX me
        LDD SX,X
        STD nx
        LDAA #EYES
        STAA nspr
        LDAA #1
        STAA nvis
        LDX sprite
        PSHX
        JSR update
        PULX
        STX me
        LDX #s_ghost
        JSR sound
        LDAB prize              ; 200, 400, 800
        INC prize
        ASLB
        LDX #prizes
        ABX
        LDD 0,X
        JSR addscore
        JMP showscor
ca_no   LDAB #RECORD
        ABX
        DEC cnt2
        BNE ca1
        RTS
prizes  FDB $0200,$0400,$0800       ; there are three ghosts

; ---------------------------------------------------------------- ghosts
; The turn of ghost gno, X = me = its record.
ghost   LDAA MODE,X
        BNE gh1
        DEC WAIT,X              ; in the house
        BNE gh_ret
        LDAA #G_OUT
        STAA MODE,X
gh_ret  RTS
gh1     CMPA #G_EYES            ; eyes: a whole step
        BNE gh2
        JSR gstep
        LDX me
        LDAA MODE,X
        CMPA #G_EYES
        BNE gh_ret
        BRA gstep
gh2     LDAB speed
        CMPA #G_FLEE
        BNE gh3
        LDAB #128
gh3     ADDB ACC,X
        STAB ACC,X
        BCC gh_ret
        JSR gstep
        JMP caught

gstep   LDX me
        LDAA HALF,X
        BEQ gs_go
        JSR arrive
        LDX me
        LDD CX,X
        CMPA #5
        BNE gs_fig
        LDAA MODE,X
        CMPB #4
        BEQ gs_home
        CMPB #3
        BNE gs_fig
        CMPA #G_OUT             ; out of the house
        BNE gs_fig
        LDAA #G_HUNT
        STAA MODE,X
        BRA gs_fig
gs_home CMPA #G_EYES            ; and home again
        BNE gs_fig
        LDAA #G_OUT
        STAA MODE,X
        BRA gs_fig
gs_go   JSR choose
        LDX me
        STAB DIR,X
        JSR leave
gs_fig  LDX me                  ; which figure?
        LDAA MODE,X
        LDAB #EYES
        CMPA #G_EYES
        BEQ gs_f1
        LDAB gno
        ADDB #5
        CMPA #G_FLEE
        BNE gs_f1
        LDAB #FLEES
        LDAA flee
        CMPA #10                ; almost over: it flashes
        BCC gs_f1
        LSRA
        ADCB #0
gs_f1   STAB nspr
        JMP update

; Way out of this cell in B. Hunting: the open way, not back, whose cell is
; nearest to the target. Fleeing: any.
choose  LDAA MODE,X
        CMPA #G_OUT
        BNE ch_eyes
        LDAA CX,X
        LDAB #0
        CMPA #5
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
corners FCB 26,16, 16,16, 16,24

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

; Half a step out of the cell: the new place, and none in the tunnel.
leave   LDX me
        INC HALF,X
        LDAB DIR,X
        LDX #halves
        ABX
        ABX
        PSHX
        LDX me
        LDD SX,X
        PULX
        ADDA 0,X
        ADDB 1,X
        STAA nx
        STAB ny
        LDX me
        LDAB #1
        STAB nvis
        LDAA nx                 ; 2-82, or outside
        CMPA #84
        BCS le_ret
        CLR nvis
le_ret  RTS
halves  FCB 0,-4, -4,0, 0,3, 4,0

; The other half: into the next cell.
arrive  JSR next
        LDX me
        STD CX,X
        CLR HALF,X
        ASLA
        ASLA
        ASLA
        ADDA #2
        STAA nx
        LDAA #7
        MUL
        ADDB #2
        STAB ny
        LDAA #1
        STAA nvis
        RTS

; -------------------------------------------------------------- score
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

; ------------------------------------------------------- clock and keys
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

; To be called at least every 100 ms. Every display command does, so that
; no key press is lost while the program draws.
tick    LDD FRC
        SUBD lastt
        PSHA
        CLRB
        ADDD lastt
        STD lastt
        PULB
        CLRA
        ADDD clock
        STD clock
        SUBD scant              ; the keys every 20 ms
        SUBD #48
        BMI ti_snd
        LDD clock
        STD scant
        BSR scankeys
ti_snd  JMP sndtick

; Keys down (keys) and keys that went down since the last call (newk).
getkeys BSR tick
        LDAA held
        STAA keys
        LDAA hits
        CLR hits
        STAA newk
        BITA #K_COLOR
        BEQ gk_ret
        LDAA set
        EORA #1
        JSR setcol
gk_ret  RTS

scankeys LDAA held
        PSHA
        CLR scan
        LDX #keytab
k_1     LDAB 0,X                ; column, row, key
        BSR column
        ANDA 1,X
        BEQ k_2
        LDAA 2,X
        ORAA scan
        STAA scan
k_2     LDAB #3
        ABX
        CPX #keyend
        BNE k_1
        LDAB #$DF               ; column 5: cursor keys
        BSR column
        LDAB shift
        ANDB #2
        BNE k_3
        LSRA                    ; bit 7 left, bit 6 right
        LSRA
        LSRA
        LSRA
        LSRA
        TAB
        ANDA #4
        LSRA                    ; K_LEFT
        ANDB #2
        ASLB
        ASLB                    ; K_RIGHT
        BRA k_4
k_3     TAB                     ; with SHIFT: up and down
        ASLA
        LDAA #0
        ROLA                    ; K_UP
        ANDB #$40
        LSRB
        LSRB
        LSRB
        LSRB                    ; K_DOWN
k_4     ABA
        ORAA scan
        STAA held
        PULB
        COMB
        STAB scan
        ANDA scan
        ORAA hits
        STAA hits
        RTS
keytab  FCB $FB,$02,K_UP,    $F7,$08,K_LEFT,  $F7,$10,K_RIGHT, $DF,$04,K_DOWN
        FCB $BF,$02,K_GO,    $EF,$01,K_PAUSE, $EF,$02,K_QUIT,  $FB,$08,K_COLOR
keyend

; Column select B: rows 0-7 in A, rows 8-9 in shift, 1 = pressed. The ROM
; scans from its interrupts, hence SEI; it leaves all columns selected.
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
        STAB shift
        RTS

; -------------------------------------------------------------- tables
speeds  FCB 165,185,200,215,230,240,250 ; ghosts, in 1/256 of Pac-Man's
fleefor FCB 40,34,28,24,20,16,12        ; turns

; Notes: half a period in cycles, length in 0.417 ms; 0,0 ends.
s_start FDB 587,300, 440,300, 349,300, 440,300, 392,300, 294,600, 0,0
s_chomp FDB 700,50, 520,50, 0,0
s_chomp2 FDB 520,50, 700,50, 0,0
s_power FDB 400,90, 330,90, 270,90, 220,90, 0,0
s_ghost FDB 600,70, 480,70, 380,70, 300,70, 240,70, 190,70, 150,120, 0,0
s_level FDB 392,240, 349,240, 311,240, 294,480, 311,240, 294,600, 0,0
s_die   FDB 300,150, 350,150, 320,150, 400,150, 370,150, 470,150, 440,150, 560,150
        FDB 530,150, 680,150, 640,150, 850,150, 800,150, 1100,150, 1300,150, 1600,400, 0,0

        INCLUDE "maze.asm"

; ---------------------------------------------------- after the program
; Not in the file: filled in at the start.
endcode
pill    EQU endcode     ; per cell: 0 empty, 1 a pill, 2 a power pill
bufold  EQU pill+99     ; the window as it is shown, and as it will be:
bufnew  EQU bufold+128  ; 8 rows of 16
dshown  EQU bufnew+128  ; segments shown of each digit
memend  EQU dshown+NDIG
