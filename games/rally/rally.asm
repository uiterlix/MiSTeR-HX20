; RALLY for the Epson HX-20's own LCD, 120 x 32 dots. HD6301 machine code,
; called from BASIC.
;
; The road is made anew for every picture in buf, one row of dots after the
; other, from the car to the horizon; then it is compared with what the LCD
; shows, and only the bytes that differ are sent. The road's middle moves from
; row to row by dx, and dx by ddx, which is the bend: that gives a parabola. A
; new bend starts at the horizon and comes nearer.
;
; The other cars have a distance ahead of ours and a place on the road's width;
; they are slower than our highest speed. In each stage enough of them must be
; overtaken before the finish. The fuel does not last: hearts on the road give more.
;
; buf has for each of the four rows of bytes 100 for the new picture and 100 as
; the LCD is. Two at the left and eight at the right do not show.

KSC     EQU $20         ; keyboard columns, low = selected
KRTN07  EQU $22         ; keyboard rows 0-7, low = pressed
KRTN89  EQU $28         ; bit 1: row 9 (SHIFT in column 5); bit 7: LCD ready
LCDCTL  EQU $26
LCDDATA EQU $2A
LCDSHAD EQU $4F
FRC     EQU $09         ; free-running counter, 614.4 kHz

PERIOD  EQU 120         ; for a picture, in 0.417 ms: 50 ms
VIEW    EQU 90          ; columns of the road
LCD     EQU 100         ; from a byte to the same as the LCD has it
STRIDE  EQU 200         ; to the next row of bytes
MIDDLE  EQU 45+64       ; the middle of the view; places are 64 too high
TOP     EQU 6*256       ; highest speed: distance per picture
SHOULD  EQU 38          ; more than this from the middle is beside the road
PX      EQU 97          ; the panel

K_UP    EQU $01         ; A: accelerate
K_LEFT  EQU $02
K_DOWN  EQU $04         ; Z: brake
K_RIGHT EQU $08
K_GO    EQU $10
K_PAUSE EQU $20
K_QUIT  EQU $40
K_COLOR EQU $80         ; C: engine sound on or off

TITLE   EQU 0           ; states
RACE    EQU 1
CRASH   EQU 2
DONE    EQU 3
OVER    EQU 4

FUELUSE EQU 70          ; of 65536, per picture: 47 s
HEART   EQU $4000       ; what a heart gives
START   EQU 40          ; place at the start of a stage

ZPOS    EQU 0           ; a car: distance ahead, 8.8
LANE    EQU 2           ; its place, -64 to 64 is the road's width
AIM     EQU 3           ; where it is going to
CSPEED  EQU 4           ; speed, 8.8
LIVE    EQU 6           ; 0: free, 1: a car, 2: the heart, always the last
CARLEN  EQU 7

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

speed   RMB 2           ; distance per picture, 8.8
pos     RMB 2           ; dots from the middle of the road, right +, 8.8
way     RMB 2           ; distance gone, 8.8
curve   RMB 2           ; the bend here, and the next one: ddx
curve2  RMB 2
togo    RMB 2           ; distance to the next one
dnext   RMB 1           ; the same, 255 at most
trackp  RMB 2           ; the one after that
hor     RMB 2           ; the horizon's place, 8.8
sky     RMB 1           ; the place it was drawn at
force   RMB 2
frames  RMB 1
way0    RMB 1           ; distance gone in this picture
inp     RMB 1           ; the keys that drive

state   RMB 1
timer   RMB 1           ; pictures left in this state, or that a message stays
stage   RMB 1
place   RMB 1
target  RMB 1
passed  RMB 2           ; cars overtaken, and the most until now
best    RMB 2
fuel    RMB 2
dist    RMB 2           ; to the finish
base    RMB 2           ; speed of the slowest others
gapmin  RMB 1           ; least distance between two others
swerve  RMB 1           ; how often they change lanes
gap     RMB 2           ; until the next one appears ahead, and behind
gapb    RMB 2
seed    RMB 2
silent  RMB 1           ; engine off
heartd  RMB 2           ; distance to the next heart, and between two
hearts  RMB 2
cars    RMB 4*CARLEN
order   RMB 8           ; the cars, farthest first
engnote RMB 8
msg     RMB 1           ; a message instead of the hills
line    RMB 22

sprp    RMB 2           ; drawing a car
bufp    RMB 2
shmul   RMB 1
solid   RMB 1
kind    RMB 1
figw    RMB 2
maskw   RMB 2

xc      RMB 2           ; making the road: its middle, 8.8
dx      RMB 2
ddx     RMB 2
tp      RMB 2           ; the row
cx      RMB 1
right   RMB 1
stripe  RMB 1
rows    RMB 1
postz   RMB 1
postx   RMB 1
height  RMB 1
cnt     RMB 1

pg      RMB 1           ; for lcd.asm
xs      RMB 1
n       RMB 1
chip    RMB 1
col     RMB 1
part    RMB 1
ctl     RMB 1
rowp    RMB 2           ; comparing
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
        CPX #memend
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
        LDD #0
        STD best
        STAA silent
        STAA msg
        LDX #cars
        STX order
        LDAB #CARLEN
        ABX
        STX order+2
        ABX
        STX order+4
        ABX
        STX order+6
        LDD FRC
        ORAB #1
        STD seed
        LDD #0
        STD togo
        STD curve2
        STD speed
        STD pos
        STD way
        STD hor
        STD curve
        COMA
        STAA sky
        LDX #track
        STX trackp
        JSR newbend
        JSR title
        LDD clock
        STD turnt

; ------------------------------------------------------------ the pictures
loop    INC frames
        JSR play
        JSR drive
        JSR others
        JSR road
        JSR posts
        JSR drawcars
        JSR mycar
        JSR skyline
        JSR show
        JSR panel
        JSR engine
wait    JSR getkeys
        LDAA newk
        BITA #K_QUIT
        BNE quit
        BITA #K_COLOR
        BEQ lo_2
        COM silent
lo_2    BITA #K_GO
        BEQ lo_3
        INC gohit
lo_3    BITA #K_PAUSE
        BEQ lo_4
        LDAA state
        CMPA #RACE
        BEQ pause
lo_4
        LDD clock
        SUBD turnt
        SUBD #PERIOD
        BMI wait
        SUBD #PERIOD            ; a whole picture late: do not catch up
        BMI lo_1
        LDD clock
        STD turnt
        BRA loop
lo_1    LDD turnt
        ADDD #PERIOD
        STD turnt
        BRA loop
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
gohit   RMB 1

; ------------------------------------------------------------ the race
; What the state asks for: the messages, the keys that count, the next state.
play    LDAA keys
        STAA inp
        LDAB state
        CMPB #RACE
        BNE far_1
        JMP pl_race
far_1
        CMPB #CRASH
        BEQ pl_crash
        CMPB #OVER
        BEQ pl_over
        JSR pilot               ; title and stage done: it drives itself
        LDAB state
        CMPB #DONE
        BEQ pl_done
pl_go   TST gohit
        BEQ pl_ret
        JMP newgame
pl_done CLR gohit
        DEC timer
        BNE pl_ret
        INC stage
        JMP newstage
pl_ret  RTS
pl_crash CLR inp
        BSR burn
        DEC timer
        BNE pl_ret
        CLR msg
        LDAA #RACE
        STAA state
        LDD #0                  ; back on the road
        STD pos
        COMA
        STAA sky
        RTS
pl_over CLR inp
        LDAA timer
        BEQ pl_ov2
        CLR gohit
        DEC timer
        BNE pl_ret
        LDX #m_score            ; what was reached, after a while
        JSR message
        LDD passed
        LDX #line+7
        JSR dec3
        LDD best
        LDX #line+18
        JSR dec3
pl_ov2  LDAA frames             ; now and then: press space
        ANDA #63
        BNE pl_go
        LDAA frames
        BITA #64
        BEQ pl_ov3
        LDX #m_space
        JSR message
        BRA pl_go
pl_ov3  LDX #m_score
        JSR message
        LDD passed
        LDX #line+7
        JSR dec3
        LDD best
        LDX #line+18
        JSR dec3
        JMP pl_go

burn    LDD fuel
        SUBD #FUELUSE
        BCC bu_1
        LDD #0
bu_1    STD fuel
        RTS

pl_race CLR gohit
        LDAA timer              ; the stage's message goes away
        BEQ ra_1
        DEC timer
        BNE ra_1
        CLR msg
        LDAA #255
        STAA sky
ra_1    BSR burn
        LDD fuel
        BNE ra_2
        LDAA inp                ; empty: it rolls to a stop
        ANDA #255-K_UP
        STAA inp
        LDD speed
        SUBD #$0020
        BCC ra_2
        LDX #m_fuel
        BRA gameover
ra_2    LDAA fuel
        CMPA #40
        BCC ra_3
        LDAA frames
        ANDA #31
        BNE ra_3
        LDX #s_low
        JSR sound
ra_3    LDD dist
        BNE pl_ret2
        LDAA place              ; the finish
        CMPA target
        BLS ra_4
        LDX #m_slow
        BRA gameover
ra_4    LDX #m_done
        JSR message
        LDAB stage
        CLRA
        LDX #line+6
        JSR dec2
        LDAB place
        CLRA
        LDX #line+20
        JSR dec2
        LDX #s_done
        JSR sound
        JSR nocars
        LDAA #DONE
        LDAB #70
        STD state               ; and timer
pl_ret2 RTS

gameover JSR message
        LDX #s_over
        JSR sound
        LDD passed
        SUBD best
        BLS go_1
        LDD passed
        STD best
go_1    LDAA #OVER
        LDAB #60
        STD state
        RTS

title   LDX #m_title
        JSR message
        JSR nocars
        LDD #0                  ; TITLE, no timer
        STD state
        STAA stage
        STAA gohit
        LDD #$FFFF
        STD fuel
        LDD #$0400
        STD speed
        BRA setstage

newgame LDD #$FFFF
        STD fuel
        LDD #0
        STD passed
        STD speed
        STD pos
        LDAA #1
        STAA stage
newstage LDX #m_stage
        JSR message
        LDAA #RACE
        LDAB #70
        STD state
        CLR gohit
        BSR setstage
        LDAB stage
        CLRA
        LDX #line+6
        JSR dec2
        LDAB target
        CLRA
        LDX #line+20
        JSR dec2
        LDX #s_start
        JMP sound
; What depends on the stage; from the ninth on it stays the same.
setstage JSR nocars
        LDD #$FEFE              ; the panel anew
        STD shown
        STD shown+2
        LDAA #START
        STAA place
        LDAB stage
        CMPB #9
        BCS ss_1
        LDAB #9
ss_1    PSHB
        LDAA #27                ; place to reach
        SBA
        STAA target
        LDAA #70
        SBA
        SBA
        SBA
        STAA gapmin
        LDAA #16
        MUL
        ADDD #$0360
        STD base
        PULB
        PSHB
        LDAA #200
        MUL
        ADDD #6800
        STD dist
        PULB
        PSHB
        LDAA #60                ; fewer hearts later on
        MUL
        ADDD #860
        STD hearts
        LDD #300
        STD heartd
        PULB
        SUBB #1
        BCC ss_2
        CLRB
ss_2    STAB swerve
        LDD #$2000
        STD gap
        STD gapb
        RTS

nocars  CLR cars+LIVE
        CLR cars+CARLEN+LIVE
        CLR cars+2*CARLEN+LIVE
        CLR cars+3*CARLEN+LIVE
        RTS

; Steers by itself: to the middle.
pilot   CLRB
        LDAA pos
        BMI pi_1
        CMPA #3
        BCS pi_2
        LDAB #K_LEFT
        BRA pi_2
pi_1    CMPA #256-3
        BCC pi_2
        LDAB #K_RIGHT
pi_2    LDAA speed
        CMPA #4
        BCC pi_3
        ORAB #K_UP
pi_3    STAB inp
        RTS

; The crash.
crash   LDAA state
        CMPA #RACE
        BNE cr_ret
        LDX #m_crash
        JSR message
        LDX #s_crash
        JSR sound
        BSR nocars
        LDD #0
        STD speed
        LDAA #CRASH
        LDAB #36
        STD state
cr_ret  RTS

random  LDAA seed+1             ; A; leaves X alone
        LDAB #109
        MUL
        ADDB seed
        ADCA #0
        STD seed
        TBA
        RTS

; ------------------------------------------------------- the other cars
others  LDX #cars
ot_1    LDAA LIVE,X
        BNE far_2
        JMP ot_next
far_2
        LDD ZPOS,X
        ADDD CSPEED,X
        BCC far_3
        JMP ot_gone
far_3
        SUBD speed
        BCC far_8
        JMP ot_past
far_8
        CMPA #251
        BCS far_4
        JMP ot_gone
far_4
        STD ZPOS,X
        CMPA #24
        BCS ot_near
        LDAB LIVE,X             ; a heart stays where it is
        CMPB #2
        BNE far_5
        JMP ot_next
far_5
        BSR random              ; another lane?
        CMPA swerve
        BCC ot_2
        JSR lane
        STAA AIM,X
        BRA ot_2
ot_near LDAB LIVE,X             ; a heart comes 6 nearer in one picture
        CMPB #2
        BNE ot_n1
        CMPA #10
        BCS ot_n2
        BRA ot_2
ot_n1   CMPA #4                 ; next to ours: do they touch?
        BCC ot_2
ot_n2   LDAA LANE,X
        BPL ot_3
        NEGA
        LDAB #160
        MUL
        NEGA
        BRA ot_4
ot_3    LDAB #160
        MUL
ot_4    SUBA pos
        BPL ot_5
        NEGA
ot_5    LDAB LIVE,X
        CMPB #2
        BEQ ot_heart
        CMPA #14
        BCC ot_2
        JMP crash
ot_heart CMPA #15
        BCC ot_next
        PSHX
        LDX #s_heart
        JSR sound
        PULX
        LDD fuel
        ADDD #HEART
        BCC ot_h1
        LDD #$FFFF
ot_h1   STD fuel
        BRA ot_gone
ot_2    LDAA LANE,X             ; to its lane
        CMPA AIM,X
        BEQ ot_next
        BLT ot_6
        DEC LANE,X
        BRA ot_next
ot_6    INC LANE,X
        BRA ot_next
ot_past LDAA LIVE,X
        CMPA #2
        BEQ ot_gone
        LDAA state
        CMPA #RACE
        BNE ot_gone
        PSHX
        LDX passed
        INX
        STX passed
        LDX #s_pass
        JSR sound
        PULX
        LDAA place
        CMPA #1
        BEQ ot_gone
        DEC place
ot_gone CLR LIVE,X
ot_next LDAB #CARLEN
        ABX
        CPX #cars+4*CARLEN
        BEQ far_6
        JMP ot_1
far_6
        LDAA state              ; new ones only in the race
        CMPA #RACE
        BEQ far_7
        JMP ot_ret
far_7
        LDD heartd              ; the next heart
        SUBB way0
        SBCA #0
        BCC ot_h2
        LDX #cars+3*CARLEN
        LDD #250*256
        STD ZPOS,X
        LDD #0
        STD CSPEED,X
        JSR lane
        STAA LANE,X
        STAA AIM,X
        LDAA #2
        STAA LIVE,X
        LDD hearts
ot_h2   STD heartd
        LDD speed
        SUBD base
        BCS ot_slow
        STD force
        LDD gap
        SUBD force
        STD gap
        BCC ot_ret
        BSR free
        BEQ ot_ret
        JSR random
        ANDA #63
        ADDA gapmin
        STAA gap
        LDD #250*256
        STD ZPOS,X
        BSR lane
        BRA ot_new
ot_slow STD force               ; we are slow: one comes from behind
        LDD gapb
        ADDD force
        STD gapb
        BCS ot_ret
        BSR free
        BEQ ot_ret
        LDD #100*256
        STD gapb
        STD ZPOS,X
        CLR ZPOS,X
        LDAA place
        CMPA #99
        BCC ot_7
        INC place
ot_7    LDAA #256-32            ; on the other side
        LDAB pos
        BPL ot_new
        LDAA #32
ot_new  STAA LANE,X
        STAA AIM,X
        INC LIVE,X
        JSR random
        TAB
        ANDB #63
        CLRA
        ADDD base
        STD CSPEED,X
ot_ret  RTS
; A lane in A; leaves X alone.
lane    JSR random
        LDAA #256-34
        CMPB #85
        BCS la_1
        CLRA
        CMPB #170
        BCS la_1
        LDAA #34
la_1    RTS
; A free car in X, or Z.
free    LDX #cars
        LDAB #CARLEN
fr_1    LDAA LIVE,X
        BEQ fr_2
        ABX
        CPX #cars+3*CARLEN
        BNE fr_1
        RTS
fr_2    INCA
        RTS

; Draws them, the farthest first.
drawcars LDX #order             ; one step of sorting each time is enough
        BSR sort
        LDX #order+2
        BSR sort
        LDX #order+4
        BSR sort
        LDX order
        BSR drawcar
        LDX order+2
        BSR drawcar
        LDX order+4
        BSR drawcar
        LDX order+6
drawcar LDAA LIVE,X
        BNE dc_1
        RTS
sort    PSHX
        LDX 2,X
        LDD ZPOS,X
        TSX
        LDX 0,X
        LDX 0,X
        SUBD ZPOS,X
        PULX
        BLS so_ret
        LDD 0,X
        PSHB
        PSHA
        LDD 2,X
        STD 0,X
        PULA
        PULB
        STD 2,X
so_ret  RTS
dc_1    LDAA LIVE,X
        STAA kind
        LDAA LANE,X
        STAA solid
        LDAB ZPOS,X
        LSRB
        LDX #rowof
        ABX
        LDAB 0,X                ; its row
        STAB cnt
        LDAA #8
        MUL
        LDX #rowtab
        ABX
        LDAB 3,X                ; sideways: lane * width / 64
        LDAA solid
        BPL dc_2
        NEGA
        MUL
        ASLD
        ASLD
        NEGA
        BRA dc_3
dc_2    MUL
        ASLD
        ASLD
dc_3    ADDA 6,X
        STAA postx
        LDX #figof
        LDAA kind
        CMPA #2
        BNE dc_4
        LDX #heartof
dc_4    LDAB cnt
        ABX
        LDAB 0,X
        LDX #figures
        ABX
        LDAA postx
        SUBA 3,X                ; its left side
        STAA postx
        LDAA 2,X
        STAA height             ; its width, really
        LDAA cnt
        SUBA 4,X                ; its top row of dots
        TAB
        LDX 0,X
        STX sprp
        ANDB #7
        LDX #bits
        ABX
        LDAB 0,X
        STAB shmul
        LSRA
        LSRA
        LSRA
        LDAB #STRIDE
        MUL
        ADDD #buf+STRIDE+2
        STD bufp
dc_col  LDAB postx
        CMPB #VIEW
        BCC dc_next
        LDX sprp
        LDD 0,X                 ; figure, and all that it covers
        STAB solid
        LDAB shmul
        MUL
        STD figw
        LDAA solid
        LDAB shmul
        MUL
        COMA
        COMB
        STD maskw
        LDX bufp
        LDAB postx
        ABX
        LDAA 0,X
        ANDA maskw+1
        ORAA figw+1
        STAA 0,X
        LDAA maskw
        INCA
        BEQ dc_next
        LDAB #STRIDE
        ABX
        DECA
        ANDA 0,X
        ORAA figw
        STAA 0,X
dc_next INC postx
        LDX sprp
        INX
        INX
        STX sprp
        DEC height
        BNE dc_col
        RTS
bits    FCB 1,2,4,8,16,32,64,128

; ------------------------------------------------------------- messages
; The line at X, 22 characters, instead of the hills.
message STX sprp
        LDX #line
        STX bufp
        LDAB #22
me_1    LDX sprp
        LDAA 0,X
        INX
        STX sprp
        LDX bufp
        STAA 0,X
        INX
        STX bufp
        DECB
        BNE me_1
        INCB
        STAB msg
        LDAB #255
        STAB sky
        RTS
; D as digits at X.
dec3    PSHX
        LDX #'0'
de_1    SUBD #100
        BCS de_2
        INX
        BRA de_1
de_2    ADDD #100
        STAB cnt
        XGDX
        PULX
        STAB 0,X
        INX
        LDAB cnt
dec2    LDAA #'0'-1
de_3    INCA
        SUBB #10
        BCC de_3
        ADDB #10+'0'
        STD 0,X
        LDAA #255
        STAA sky
        RTS
;            0123456789012345678901
m_title FCB "   RALLY  PRESS SPACE "
m_space FCB " PRESS SPACE TO DRIVE "
m_stage FCB "STAGE 00 GOAL PLACE 00"
m_done  FCB "STAGE 00 DONE PLACE 00"
m_crash FCB "         CRASH        "
m_fuel  FCB "GAME OVER  OUT OF FUEL"
m_slow  FCB "GAME OVER    TOO SLOW "
m_score FCB "PASSED 000   BEST  000"

; ---------------------------------------------------------------- sound
; The engine, when nothing else sounds: three gears.
engine  LDX sndp
        BNE en_ret
        LDAA sndon
        BNE en_ret
        LDAA silent
        BNE en_ret
        LDAA state
        BEQ en_ret
        CMPA #CRASH
        BEQ en_ret
        LDD speed
        LSRD
        LSRD
        LSRD
        LDX #2000
        LDAA #15
        CMPB #56
        BCS en_1
        SUBB #56
        LDX #1600
        LDAA #9
        CMPB #64
        BCS en_1
        SUBB #64
        LDX #1300
        LDAA #6
en_1    STX engnote
        MUL
        STD force
        LDD engnote
        SUBD force
        STD engnote
        LDD #300
        STD engnote+2
        LDD #0
        STD engnote+6
        LDX #engnote
        JMP sound
en_ret  RTS
s_pass  FDB 420,60,320,60,0,0
s_heart FDB 462,70,388,70,291,140,0,0
s_low   FDB 260,150,0,0
s_crash FDB 900,60,2400,80,1300,60,2700,120,1700,70,2900,160,2100,100,2950,300,0,0
s_start FDB 776,240,582,360,0,0
s_done  FDB 582,240,462,240,388,240,291,600,0,0
s_over  FDB 582,360,693,360,776,360,924,900,0,0

; ------------------------------------------------------------- the driving
drive   LDD speed
        LDX #6                  ; without a key it slows down a little
        PSHX
        LDAA inp
        BITA #K_DOWN
        BEQ dr_1
        PULX
        LDX #48
        PSHX
        BRA dr_2
dr_1    BITA #K_UP
        BEQ dr_2
        PULX
        LDD speed
        ADDD #14
        SUBD #TOP
        BCS dr_0
        LDD #0
dr_0    ADDD #TOP
        STD speed
        BRA dr_3
dr_2    TSX
        LDD speed
        SUBD 0,X
        BCC dr_2a
        LDD #0
dr_2a   STD speed
        PULX
dr_3    LDAA pos                ; beside the road
        BPL dr_4
        NEGA
dr_4    CMPA #SHOULD
        BCS dr_6
        LDD speed
        SUBD #$0180
        BCS dr_6
        LDD speed
        SUBD #40
        STD speed
dr_6    LDD speed               ; go
        LDAB way
        STAB way0
        LDAB speed+1
        ADDD way
        STD way
        SUBA way0               ; dots gone now
        STAA way0
        TAB
        CLRA
        STD force
        LDD dist
        SUBD force
        BCC dr_5
        LDD #0
dr_5    STD dist
        LDAA way                ; a post passes: does it hit?
        ANDA #63
        CMPA way0
        BCC dr_5b
        LDAA pos
        BPL dr_5a
        NEGA
dr_5a   CMPA #47
        BCS dr_5b
        LDAA speed
        BEQ dr_5b
        JSR crash
dr_5b   CLRA
        LDAB way0
        STD force
        LDD togo
        SUBD force
        STD togo
        BHI dr_7
        JSR newbend
dr_7    LDAB #255
        LDAA togo
        BNE dr_8
        LDAB togo+1
dr_8    STAB dnext
        LDAA curve+1            ; the bend pushes outwards, and turns the sky
        LDAB curve
        BPL dr_9
        NEGA
dr_9    LDAB speed              ; rounded up, but not from a standstill
        BNE dr_9a
        LDAB speed+1
        BEQ dr_9b
        CLRB
dr_9a   INCB
dr_9b
        MUL
        ASLD
        STD force
        LDAA curve
        BMI dr_10
        LDD pos
        SUBD force
        STD pos
        LSR force
        ROR force+1
        LDD hor
        ADDD force
        BRA dr_11
dr_10   LDD pos
        ADDD force
        STD pos
        LSR force
        ROR force+1
        LDD hor
        SUBD force
dr_11   STD hor
        LDD speed               ; steer, if it moves
        SUBD #$0040
        BCS dr_14
        LDAA inp
        BITA #K_LEFT
        BEQ dr_12
        LDD pos
        SUBD #$0200
        STD pos
        LDAA inp
dr_12   BITA #K_RIGHT
        BEQ dr_14
        LDD pos
        ADDD #$0200
        STD pos
dr_14   LDAA pos                ; not too far
        BMI dr_15
        CMPA #50
        BCS dr_16
        LDAA #50
        BRA dr_17
dr_15   CMPA #256-50
        BCC dr_16
        LDAA #256-50
dr_17   CLRB
        STD pos
dr_16   RTS

; The next bend begins here.
newbend LDD curve2
        STD curve
nb_0    LDX trackp
        LDD 2,X
        BNE nb_1
        LDX #track
        STX trackp
        BRA nb_0
nb_1    ADDD togo
        STD togo
        LDD 0,X
        STD curve2
        LDAB #4
        ABX
        STX trackp
        RTS
; The bend that comes, and the distance until then.
track   FDB 30,300, 0,300, -24,260, 20,300, 0,200, -36,300, -10,200, 0,300, 14,300, 36,250, 0,300, -30,200, 30,250, 0,300, 0,0

; --------------------------------------------------------------- the road
road    LDX #buf+STRIDE         ; empty
        LDD #0
ro_c    STD 0,X
        STD 2,X
        STD 4,X
        STD 6,X
        STD 8,X
        STD 10,X
        STD 12,X
        STD 14,X
        STD 16,X
        STD 18,X
        STD 20,X
        STD 22,X
        STD 24,X
        STD 26,X
        STD 28,X
        STD 30,X
        LDAB #32
        ABX
        CLRB
        CPX #buf+STRIDE+96
        BEQ ro_c2
        CPX #buf+2*STRIDE+96
        BEQ ro_c2
        CPX #buf+3*STRIDE+96
        BEQ ro_0
        BRA ro_c
ro_c2   LDAB #STRIDE-96
        ABX
        CLRB
        BRA ro_c

ro_0    LDD #MIDDLE*256         ; at the car
        SUBD pos
        STD xc
        LDAA pos                ; to the middle, at the horizon
        BPL ro_1
        NEGA
        LDAB #11
        MUL
        STD dx
        LDD #0
        SUBD dx
        BRA ro_2
ro_1    LDAB #11
        MUL
ro_2    STD dx
        LDD curve
        STD ddx
        LDX #rowtab+23*8
        LDAA #24
        STAA rows
ro_row  STX tp
        LDAA 4,X                ; does the next bend begin here?
        CMPA dnext
        BCS ro_3
        LDD curve2
        STD ddx
        LDAA 4,X
ro_3    ADDA way                ; stripes, moving
        ANDA 5,X
        STAA stripe
        LDD xc
        ADDD dx
        STD xc
        SUBA #64
        STAA 6,X
        STAA cx
        LDAB 3,X
        ABA
        STAA right
        LDD dx
        ADDD ddx
        STD dx
        LDAB cx                 ; left edge
        SUBB 3,X
        CMPB #VIEW
        BCC ro_5
        LDAA 2,X
        LDX 0,X
        ABX
        TST stripe
        BEQ ro_4
        TAB
        ORAA 0,X
        STAA 0,X
        TBA
        ORAA 1,X
        STAA 1,X
        TBA
ro_4    ORAA 2,X
        STAA 2,X
        LDX tp
ro_5    LDAB right
        CMPB #VIEW
        BCC ro_7
        LDAA 2,X
        LDX 0,X
        ABX
        TST stripe
        BEQ ro_6
        TAB
        ORAA 4,X
        STAA 4,X
        TBA
        ORAA 3,X
        STAA 3,X
        TBA
ro_6    ORAA 2,X
        STAA 2,X
        LDX tp
ro_7    LDAB stripe             ; the line in the middle
        BNE ro_8
        LDAB cx
        CMPB #VIEW
        BCC ro_8
        LDAA 2,X
        LDX 0,X
        ABX
        ORAA 2,X
        STAA 2,X
        LDX tp
ro_8    XGDX
        SUBD #8
        XGDX
        DEC rows
        BEQ ro_ret
        JMP ro_row
ro_ret  RTS

; Posts beside the road, 64 apart.
posts   LDAA way
        ANDA #63
        NEGA
        ADDA #64
po_1    STAA postz
        LSRA
        TAB
        LDX #rowof
        ABX
        LDAB 0,X                ; its row
        PSHB
        LSRB
        LSRB
        ADDB #2
        LDAA 0,X
        LSRA
        ABA
        STAA height
        PULB
        CMPB height
        BCC po_2
        STAB height
po_2    ASLB
        ASLB
        ASLB
        LDX #rowtab
        ABX
        LDAA 3,X                ; a little beside the edge
        TAB
        LSRB
        LSRB
        ABA
        ADDA #4
        TAB
        PSHB
        ADDB 6,X
        STAB postx
        STX tp
        BSR post
        LDX tp
        PULB
        LDAA 6,X
        SBA
        STAA postx
        BSR post
        LDAA postz
        ADDA #64
        BCC po_1
        RTS

; One at column postx, from row X upwards.
post    LDAA postx
        CMPA #VIEW
        BCC pt_ret
        LDAA height
        BEQ pt_ret
        STAA cnt
pt_1    PSHX
        LDAA 2,X
        LDX 0,X
        LDAB postx
        ABX
        TAB
        ORAA 2,X
        STAA 2,X
        LDAA height
        CMPA #10
        BCS pt_2
        ORAB 3,X
        STAB 3,X
pt_2    PULX
        XGDX
        SUBD #8
        XGDX
        DEC cnt
        BNE pt_1
pt_ret  RTS

; The own car, always in the middle of the view.
mycar   LDAA state
        CMPA #CRASH
        BNE my_0
        LDAA frames
        ANDA #4
        BNE my_bang
my_0    JMP owncar              ; made by tables.py, for speed
my_bang LDX #bang
        STX rowp
        LDX #buf+3*STRIDE+2+37     ; and one row of bytes higher
        LDAA #17
        STAA cnt
my_1    PSHX
        LDX rowp
        LDD 0,X
        STD dx
        LDD 2,X
        STD ddx
        LDAB #4
        ABX
        STX rowp
        PULX
        LDAA 0,X
        ANDA ddx+1
        ORAA dx+1
        STAA 0,X
        XGDX
        SUBD #STRIDE
        XGDX
        LDAA 0,X
        ANDA ddx
        ORAA dx
        STAA 0,X
        LDAB #STRIDE+1
        ABX
        DEC cnt
        BNE my_1
        RTS

; The horizon.
skyline LDAA msg
        BNE sk_msg
        LDAB hor                ; only when it has moved
        ANDB #127               ; 255 in sky: draw it anyway
        CMPB sky
        BEQ sk_ret
        STAB sky
        LDX #hills
        ABX
        JMP drawsky             ; so is this
sk_ret  RTS
sk_msg  LDAA sky                ; or a message, once
        CMPA #255
        BNE sk_ret
        DEC sky
        LDX #line
        STX sprp
        LDX #buf+2
        BSR puttext
        LDD #0
        STD 0,X
        RTS
; 22 characters from sprp to X. (n characters: puttextn, with n in cnt)
puttext LDAA #22
        STAA cnt
puttextn STX bufp
tx_1    LDX sprp
        LDAA 0,X
        INX
        STX sprp
        LDX #blank
        CMPA #'/'
        BNE tx_0
        LDX #slash
tx_0    SUBA #'0'
        BCS tx_3
        CMPA #10
        BCS tx_2
        SUBA #'A'-'9'-1
tx_2    LDAB #3
        MUL
        ADDD #font
        XGDX
tx_3    LDD 0,X
        STD dx
        LDAA 2,X
        LDX bufp
        STAA 2,X
        LDD dx
        STD 0,X
        CLR 3,X
        LDAB #4
        ABX
        STX bufp
        DEC cnt
        BNE tx_1
        RTS
blank   FCB 0,0,0
slash   FCB $18,$04,$03

; ------------------------------------------------------------- to the LCD
; Compares every row of bytes with what the LCD shows, LCD further on, and sends
; the parts that differ. Up to six equal bytes between two such parts go along:
; a new start takes longer. The bytes right of the view are always equal, so
; that looking a little too far does no harm.
show    LDD #0
        STD buf+STRIDE+2+VIEW
        STD buf+2*STRIDE+2+VIEW
        STD buf+3*STRIDE+2+VIEW
        CLR pg
        LDX #buf+2
sh_row  STX rowp
        CLR colno
sh_1    LDAB colno              ; 18 at a time while they are equal
        CMPB #VIEW-17
        BCS sh_f
        JMP sh_t
sh_f
        LDD 0,X
        SUBD LCD+0,X
        BNE sd_0
        LDD 2,X
        SUBD LCD+2,X
        BNE sd_2
        LDD 4,X
        SUBD LCD+4,X
        BNE sd_4
        LDD 6,X
        SUBD LCD+6,X
        BNE sd_6
        LDD 8,X
        SUBD LCD+8,X
        BNE sd_8
        LDD 10,X
        SUBD LCD+10,X
        BNE sd_10
        LDD 12,X
        SUBD LCD+12,X
        BNE sd_12
        LDD 14,X
        SUBD LCD+14,X
        BNE sd_14
        LDD 16,X
        SUBD LCD+16,X
        BNE sd_16
        LDAB #18
        ABX
        ADDB colno
        STAB colno
        CMPB #VIEW-17
        BCS sh_f
        JMP sh_t
sd_16   LDAB #16
        BRA sh_at
sd_14   LDAB #14
        BRA sh_at
sd_12   LDAB #12
        BRA sh_at
sd_10   LDAB #10
        BRA sh_at
sd_8    LDAB #8
        BRA sh_at
sd_6    LDAB #6
        BRA sh_at
sd_4    LDAB #4
        BRA sh_at
sd_2    LDAB #2
        BRA sh_at
sd_0    CLRB
sh_at   ABX                     ; one of these two differs
        ADDB colno
        LDAA 0,X
        CMPA LCD,X
        BNE sh_diff
        INX
        INCB
        CMPB #VIEW
        BEQ sh_nx
        LDAA 0,X
sh_diff STAB first
        STX firstp
        BRA sh_2
sg_6    INX
sg_5    INX
sg_4    INX
sg_3    INX
sg_2    INX
sg_1    INX
        LDAA 0,X
sh_2    STAA LCD,X              ; one that differs
        INX
        LDAA 0,X
        CMPA LCD,X
        BNE sh_2
        LDAA 1,X
        CMPA LCD+1,X
        BNE sg_1
        LDAA 2,X
        CMPA LCD+2,X
        BNE sg_2
        LDAA 3,X
        CMPA LCD+3,X
        BNE sg_3
        LDAA 4,X
        CMPA LCD+4,X
        BNE sg_4
        LDAA 5,X
        CMPA LCD+5,X
        BNE sg_5
        LDAA 6,X
        CMPA LCD+6,X
        BNE sg_6
        PSHX                    ; X is behind the last one
        XGDX
        SUBD rowp
        STAB colno
        LDAA first
        STAA xs
        SBA
        NEGA
        STAA n
        LDX firstp
        JSR sp_1
        PULX
        JMP sh_1
sh_nx   JMP sh_next
sh_t    CMPB #VIEW              ; the rest two at a time
        BCC sh_next
        LDD 0,X
        SUBD LCD,X
        BNE sh_t0
        INX
        INX
        LDAB colno
        ADDB #2
        STAB colno
        BRA sh_t
sh_next INC pg
        LDAA pg
        CMPA #4
        BEQ sh_ret
        LDX rowp
        LDAB #STRIDE
        ABX
        JMP sh_row
sh_ret  RTS
sh_t0   CLRB
        JMP sh_at

; --------------------------------------------------------------- the panel
; One of its four rows each time: place and place to reach, speed, fuel,
; metres to the finish.
; Only what has changed since.
panel   LDAA frames
        ANDA #3
        STAA pg
        TAB
        LDX #shown
        ABX
        TAB
        LDAA speed+1
        ANDA #$F8
        CMPB #1
        BEQ pa_s
        LDAA place
        ADDA target
        TSTB
        BEQ pa_k
        LDAA fuel
        CMPB #2
        BEQ pa_k
        LDAA dist+1
        ANDA #$FE
pa_k    BRA pa_s2
pa_s    ADDA speed
pa_s2   CMPA 0,X
        BNE pa_new
        RTS
pa_new  STAA 0,X
        LDAA pg
        BEQ pa_pl
        CMPA #1
        BEQ pa_sp
        LDX #ptext
        CMPA #2
        BEQ pa_fu
        LDAA sky
        PSHA
        LDAA #'0'               ; metres: half the distance
        STAA 0,X
        LDD dist
        LSRD
pa_3    SUBD #1000
        BCS pa_4
        INC 0,X
        BRA pa_3
pa_4    ADDD #1000
        INX
        JSR dec3
        PULA
        STAA sky
        LDAA #'M'
        STAA ptext+4
        BRA pa_txt
pa_fu   STX sprp
        LDAA #'F'
        STAA ptext
        LDAB fuel
pa_bar  LSRB                    ; 0 to 15 columns
        LSRB
        LSRB
        LSRB
        PSHB
        LDAA #1
        STAA cnt
        LDX #digits
        JSR puttextn
        PULB
        LDAA #16
        STAA cnt
pa_1    LDAA #$1F
        CMPB #255
        BNE pa_2
        LDAA #$11
        INCB
pa_2    STAA 0,X
        DECB
        INX
        DEC cnt
        BNE pa_1
        BRA pa_send
pa_pl   LDAB place
        CLRA
        LDX #ptext
        JSR dec2k
        LDAA #'/'
        STAA ptext+2
        LDAB target
        LDX #ptext+3
        JSR dec2k
        BRA pa_txt
pa_sp   LDD speed               ; 0 to 192
        LSRD
        LSRD
        LSRD
        LDX #ptext
        LDAA sky
        PSHA
        CLRA
        JSR dec3
        PULA
        STAA sky
        LDAA #'K'
        LDAB #'M'
        STD ptext+3
pa_txt  LDX #ptext
        STX sprp
        LDX #digits
        LDAA #5
        STAA cnt
        JSR puttextn
pa_send LDAA #PX
        STAA xs
        LDAA #20
        STAA n
        LDX #digits
        JMP sp_1
dec2k   LDAA sky                ; dec2, but no new message
        PSHA
        JSR dec2
        PULA
        STAA sky
        RTS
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

        INCLUDE "tables.asm"
endcode
buf     EQU endcode
memend  EQU buf+4*STRIDE
