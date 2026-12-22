; PACMAN for the Epson HX-20's own LCD, 120 x 32 dots. HD6301 machine code,
; called from BASIC (see ../../make.py). The version for the external display is in
; the directory above; the rules are the same and shared with it.
;
; Six controller chips of 40 x 16 dots each drive the LCD. The ROM's routines
; for it take their time, so the program talks to the chips itself, as the ROM
; does (its routine at $F50D): a byte is eight dots, and takes about 40 cycles.
; In every picture everything that moves takes a step of one dot; there are 20
; pictures a second in the first level and 30 from the seventh on. They are
; made in memory, and only the bytes around the figures are sent.
;
; The maze has 15 x 5 cells of 6 x 6 dots, walls included; the figures are 5 x 5.

KSC     EQU $20         ; keyboard columns, low = selected
KRTN07  EQU $22         ; keyboard rows 0-7, low = pressed
KRTN89  EQU $28         ; bit 1: row 9 (SHIFT in column 5); bit 7: LCD ready
LCDCTL  EQU $26         ; bits 0-2: chip, 3: 1 command, 0 data; others not ours
LCDDATA EQU $2A         ; writing: the byte; reading gives the chip its clock
LCDSHAD EQU $4F         ; the ROM's copy of LCDCTL
FRC     EQU $09         ; free-running counter, 614.4 kHz

W       EQU 16          ; cells; the 16th column is outside, in the tunnel
H       EQU 5
HOUSEX  EQU 7
HOUSEY  EQU 2
RIGHT   EQU 14
BOTTOM  EQU 4
OUTSIDE EQU 15
CELL    EQU 6
MAZEW   EQU 91          ; dots
HIDDEN  EQU 100         ; a place where a figure does not show
PX      EQU 95          ; the panel: six characters of 4 dots

K_UP    EQU $01         ; the four directions in the order of the exits
K_LEFT  EQU $02
K_DOWN  EQU $04
K_RIGHT EQU $08
K_GO    EQU $10
K_PAUSE EQU $20
K_QUIT  EQU $40
K_COLOR EQU $80         ; not used here

; What moves: Pac-Man and three ghosts, a record each.
CX      EQU 0           ; cell
CY      EQU 1
DIR     EQU 2           ; 0 up, 1 left, 2 down, 3 right
HALF    EQU 3           ; dots gone from there to the next one, 0-5
SX      EQU 4           ; place on the screen
SY      EQU 5
SPR     EQU 6           ; figure
MODE    EQU 7           ; ghosts: see below
ACC     EQU 8           ; ghosts: part of a step saved up
WAIT    EQU 9           ; ghosts: pictures to stay in the house
OX      EQU 10          ; where it is on the LCD now
OY      EQU 11
RECORD  EQU 12
G_WAIT  EQU 0           ; in the house
G_OUT   EQU 1           ; leaving it
G_HUNT  EQU 2
G_FLEE  EQU 3           ; Pac-Man has eaten a power pill
G_EYES  EQU 4           ; eaten, on the way home

        ORG $0A40
        JMP start

; ------------------------------------------------------------------ data
lastt   RMB 2           ; clock: FRC at the last look, and the time
clock   RMB 2
scant   RMB 2           ; when the keys were last looked at
turnt   RMB 2           ; start of this picture's time
seed    RMB 2

keys    RMB 1           ; keys down now
newk    RMB 1           ; keys that went down since the last look
held    RMB 1           ; the same two while they are being collected
hits    RMB 1
scan    RMB 1
shift   RMB 1
want    RMB 1           ; direction asked for

ents    RMB 48          ; the four records
me      RMB 2           ; the one that moves
cnt     RMB 1
cnt2    RMB 1
sprite  RMB 2

tx      RMB 1           ; a ghost chooses: target, way, best way
ty      RMB 1
best    RMB 1
bestd   RMB 1
way     RMB 1
back    RMB 1
open    RMB 1
gno     RMB 1

pills   RMB 1           ; left in the maze
flee    RMB 1           ; time the ghosts still flee, in four pictures
prize   RMB 1           ; ghosts eaten in that time
phase   RMB 1           ; time until the ghosts change between hunting
hunt    RMB 1           ; and going to their corners
speed   RMB 1
period  RMB 2           ; time for a picture, in 0.417 ms
dead    RMB 1
moving  RMB 1
frames  RMB 1           ; counts the pictures
lives   RMB 1
level   RMB 1           ; binary, from 1
levbcd  RMB 1
score   RMB 3           ; BCD
high    FCB 0,0,0
chomp   RMB 1

        INCLUDE "../../lib/sound.asm"
        INCLUDE "draw.asm"

; ------------------------------------------------------------ start, end
start   LDD #$1234
        STD seed
        CLR hits
        CLR held
        JSR sndinit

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
        JSR showlife
        JSR play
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
        JSR places
        JSR render
        BRA g_life
g_over  JSR newhigh
        LDX #t_over
        JSR message
        JSR waitgo
        BCC game
quit    RTS

; Waits for SPACE. C set: quit instead.
waitgo  JSR getkeys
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
        LDD clock
        SUBD turnt
        BMI de1
        RTS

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
        JSR setspeed
newmaze LDX #pill               ; a pill in every cell
        LDAB #W*H
nm1     LDAA #1
        PSHB
        ANDB #15                ; but not outside: B counts down from 80,
        CMPB #1                 ; so that is the last of each 16
        BNE nm2
        CLRA
nm2     PULB
        STAA 0,X
        INX
        DECB
        BNE nm1
        LDX #pill
        CLR HOUSEY*W+6,X        ; nor in the house
        CLR HOUSEY*W+7,X
        CLR HOUSEY*W+8,X
        CLR 4*W+7,X             ; and where Pac-Man starts
        LDAA #2
        STAA 0,X                ; four power pills
        STAA 14,X
        STAA 4*W,X
        STAA 4*W+14,X
        LDAA #15*H-4
        STAA pills

; Everybody to his place.
places  LDX #startat
        STX sprite
        LDX #ents
        LDAA #4
        STAA cnt
pq1     LDAB #OX                ; not the place on the LCD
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
        INX
        INX
        DEC cnt
        BNE pq1
        CLR flee
        CLR hunt
        CLR frames
        LDAA #40
        STAA phase
        CLR dead
        LDAA #1
        STAA want
        RTS
;           cell dir dots place  figure mode acc wait
startat FCB 7,4, 1,0, 43,25, F_SHUT,0,0,0
        FCB 7,1, 1,0, 43,7,  F_GHOST1,G_HUNT,0,0
        FCB 7,2, 0,0, 43,13, F_GHOST1,G_WAIT,0,60
        FCB 6,2, 3,0, 37,13, F_GHOST1,G_WAIT,0,210

; The maze is empty: it flashes, the next one is faster.
nextlev LDX #s_level
        JSR sound
        LDAA #6
nl1     PSHA
        JSR invert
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
nl2     BSR setspeed
        JSR newmaze
        JMP drawall

; The speeds of this level.
setspeed LDAB level
        CMPB #7
        BCS ss_1
        LDAB #7
ss_1    LDX #speeds-1
        ABX
        LDAA 0,X
        STAA speed
        LDAB periods-speeds,X
        CLRA
        STD period
        RTS

die     LDX #s_die
        JSR sound
        LDD #1000
        JSR delay
        LDAA #HIDDEN            ; the ghosts go
        STAA ents+RECORD+SX
        STAA ents+2*RECORD+SX
        STAA ents+3*RECORD+SX
        LDX #dying              ; Pac-Man opens wide and shrinks
dy1     PSHX
        LDAA 0,X
        STAA ents+SPR
        JSR render
        LDD #400
        JSR delay
        PULX
        INX
        CPX #dying+5
        BNE dy1
        LDAA #HIDDEN
        STAA ents+SX
        JSR render
        LDD #1200
        JMP delay
dying   FCB F_UP1,F_UP2,F_DIE1,F_DIE2,F_DIE3

; ------------------------------------------------------------- the game
; Picture after picture, until the maze is empty, Pac-Man is caught or Q
; comes.
play    JSR getkeys
p_late  LDD clock
        STD turnt
p_loop  INC frames
        JSR pacstep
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
        JSR render
        LDAA dead
        BNE p_end
        LDAA pills
        BEQ p_end
        LDAA frames
        ANDA #3
        BNE p_wait
        JSR timers
p_wait  JSR getkeys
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
        SUBD period
        BMI p_wait
        SUBD period             ; a whole picture late: do not try to catch up
        BPL p_late
        LDD turnt
        ADDD period
        STD turnt
        BRA p_loop
p_end   RTS

pause   LDX #t_pause
        JSR message
pa1     JSR getkeys
        LDAA newk
        BITA #K_PAUSE|K_QUIT|K_GO
        BEQ pa1
        ANDA #K_QUIT
        BNE pa2
        JSR showlife
        CLR newk
pa2     RTS

; The time the ghosts flee; else hunting (480 pictures) and corners (160).
timers  LDAA flee
        BEQ ti1
        DECA
        STAA flee
        BNE ti_ret
        LDAB #G_FLEE            ; over: those that still flee hunt again
        LDAA #G_HUNT
        BRA change
ti_ret  RTS
ti1     DEC phase
        BNE ti_ret
        LDAA #120
        LDAB hunt
        EORB #1
        STAB hunt
        BNE ti2
        LDAA #40
ti2     STAA phase
        RTS

; Ghosts in mode B change to mode A.
change  LDX #ents+RECORD
        BSR ch_one
        LDX #ents+2*RECORD
        BSR ch_one
        LDX #ents+3*RECORD
ch_one  CMPB MODE,X
        BNE ch_no
        STAA MODE,X
ch_no   RTS

; One dot on for X = me; the next cell after six. Z set: it is in a cell now.
move    LDX me
        LDAA HALF,X
        BNE mo_1
        LDAA CX,X
        CMPA #OUTSIDE
        BNE mo_1
        LDAA #MAZEW             ; in the tunnel: from which side?
        LDAB DIR,X
        CMPB #1
        BEQ mo_0
        LDAA #1-CELL
mo_0    STAA SX,X
mo_1    LDAB DIR,X
        LDX #steps
        ABX
        ABX
        LDD 0,X
        LDX me
        ADDA SX,X
        ADDB SY,X
        STD SX,X
        INC HALF,X
        LDAA HALF,X
        CMPA #CELL
        BNE mo_ret
        JSR next
        LDX me
        STD CX,X
        LDAB #CELL
        MUL
        INCB
        STAB SX,X
        CLR HALF,X              ; Z set
mo_ret  RTS

; --------------------------------------------------------------- Pac-Man
; In a cell he takes the way asked for if it is open, else goes on; between
; two cells he can only turn round.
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
        LDAA #F_SHUT
        STAA SPR,X
        RTS
pa_go   LDX me
        STAB DIR,X
        BRA pa_on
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
        LDAA #CELL
        SUBA HALF,X
        STAA HALF,X
pa_on   JSR move
        PSHA
        TPA
        PSHA
        LDX me
        LDAB frames             ; the mouth: shut, half, wide, half, two
        LSRB                    ; pictures each
        ANDB #3
        BEQ pa_m2
        LDAA #F_UP1
        CMPB #2
        BNE pa_m1
        LDAA #F_UP2
pa_m1   TAB
        ADDB DIR,X
pa_m2   STAB SPR,X              ; F_SHUT is 0
        PULA
        TAP
        PULA
        BEQ pa_in
        JMP caught
pa_in   LDD CX,X                ; in a cell: is there a pill?
        JSR cell
        LDX #pill
        ABX
        LDAA 0,X
        BNE pa_eat
        JMP caught
pa_eat  CLR 0,X
        PSHA
        DEC pills
        LDD ents+CX
        JSR unpill
        PULA
        DECA
        BNE pa_power
        LDD #$0010
        JSR addscore
        LDAA sndon              ; two sounds in turn, if it is quiet
        BNE pa_scor
        LDX #s_chomp
        COM chomp
        BEQ pa_c1
        LDX #s_chomp2
pa_c1   JSR sound
        BRA pa_scor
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
        LDAB #G_HUNT
        LDAA #G_FLEE
        JSR change
pa_scor JSR showscor

; Does Pac-Man touch a ghost? It eats him, or he eats it if it flees.
caught  LDX #ents+RECORD
        LDAA #3
        STAA cnt2
ca1     LDAA MODE,X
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
        LDAA #F_EYES
        STAA SPR,X
        LDX #s_ghost
        JSR sound
        LDAB prize              ; 200, 400, 800
        INC prize
        ASLB
        LDX #prizes
        ABX
        LDD 0,X
        JSR addscore
        JSR showscor
        BRA caught              ; the others too
ca_no   LDAB #RECORD
        ABX
        DEC cnt2
        BNE ca1
        RTS
prizes  FDB $0200,$0400,$0800       ; there are three ghosts

; ---------------------------------------------------------------- ghosts
; Ghost gno, X = me = its record.
ghost   LDAA MODE,X
        BNE gh1
        DEC WAIT,X              ; in the house
        BNE gh_ret
        LDAA #G_OUT
        STAA MODE,X
gh_ret  RTS
gh1     CMPA #G_EYES            ; eyes: two dots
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
        BNE gs_on
        JSR choose
        LDX me
        STAB DIR,X
gs_on   JSR move
        BNE gs_fig
        LDD CX,X
        CMPA #HOUSEX
        BNE gs_fig
        LDAA MODE,X
        CMPB #HOUSEY
        BEQ gs_home
        CMPB #HOUSEY-1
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
gs_fig  LDX me                  ; which figure?
        LDAA MODE,X
        LDAB #F_EYES
        CMPA #G_EYES
        BEQ gs_f2
        LDAB #F_GHOST1
        CMPA #G_FLEE
        BNE gs_f1
        LDAA flee
        CMPA #15                ; almost over: it flashes
        BCC gs_f0
        BITA #1
        BNE gs_f1
gs_f0   LDAB #F_FLEE1
gs_f1   LDAA frames             ; two kinds of feet
        BITA #4
        BEQ gs_f2
        INCB
gs_f2   STAB SPR,X
        RTS

; ---------------------------------------------------------- in the maze
        INCLUDE "../walk.asm"

; -------------------------------------------------------------- score
        INCLUDE "../score.asm"

; ------------------------------------------------------- clock and keys
        INCLUDE "../clock.asm"

; Keys down (keys) and keys that went down since the last call (newk).
getkeys BSR tick
        LDAA held
        STAA keys
        LDAA hits
        CLR hits
        STAA newk
        RTS

        INCLUDE "../keys.asm"

; -------------------------------------------------------------- tables
speeds  FCB 165,185,200,215,230,240,250 ; ghosts, in 1/256 of Pac-Man's
periods FCB 120,112,104,97,91,85,80     ; for a picture: 50 to 33 ms
fleefor FCB 50,43,36,30,24,20,16        ; in four pictures

; Notes: half a period in cycles, length in 0.417 ms; 0,0 ends.
s_start FDB 587,300, 440,300, 349,300, 440,300, 392,300, 294,600, 0,0
s_chomp FDB 700,50, 520,50, 0,0
s_chomp2 FDB 520,50, 700,50, 0,0
s_power FDB 400,90, 330,90, 270,90, 220,90, 0,0
s_ghost FDB 600,70, 480,70, 380,70, 300,70, 240,70, 190,70, 150,120, 0,0
s_level FDB 392,240, 349,240, 311,240, 294,480, 311,240, 294,600, 0,0
s_die   FDB 300,150, 350,150, 320,150, 400,150, 370,150, 470,150, 440,150, 560,150
        FDB 530,150, 680,150, 640,150, 850,150, 800,150, 1100,150, 1300,150, 1600,400, 0,0

t_press FCB "PRESS SPACE "
t_ready FCB "READY       "
t_over  FCB " GAME  OVER "
t_pause FCB "PAUSE       "
t_level FCB "LEV "

        INCLUDE "tables.asm"

; ---------------------------------------------------- after the program
; Not in the file: filled in at the start.
endcode
pill    EQU endcode     ; per cell: 0 empty, 1 a pill, 2 a power pill
scr     EQU pill+W*H    ; for each row of bytes: 120 as they are on the LCD,
bg      EQU scr+120     ; and 120 without the figures
memend  EQU scr+960
