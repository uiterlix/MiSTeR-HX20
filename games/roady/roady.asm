; ROADY for the Epson HX-20's own LCD, 120 x 32 dots. HD6301 machine code,
; called from BASIC.
;
; A road seen from above, on its side: it moves from right to left. The world is
; endless in columns of dots, numbered modulo 256; way is the one at the left of
; the view. ring has the picture of the road alone for 128 of them, twice in a
; row, so that any 90 successive ones can be copied at once; edge has the row of
; dots of the road's upper edge. New columns are made as the road moves on.
;
; The copying is done by a list of LDD and STD instructions, which the program
; makes when it starts. Then come the figures, and show sends what has changed.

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
SPRITES EQU buf+2       ; where the figures' rows of dots are counted from
COPYLEN EQU 5*VIEW/2+1  ; the instructions to copy a row of bytes
AHEAD   EQU 112         ; columns made ahead of way
TOP     EQU 6*256       ; highest speed: dots per picture
GAIN    EQU 16          ; faster, per picture
STEER   EQU $01C0       ; dots up or down per picture
MYX     EQU 8           ; our car's left side; it is 12 long and 7 high
PX      EQU 97          ; the panel

K_UP    EQU $01         ; A
K_LEFT  EQU $02         ; K: brake
K_DOWN  EQU $04         ; Z
K_RIGHT EQU $08         ; L: accelerate
K_GO    EQU $10
K_PAUSE EQU $20
K_QUIT  EQU $40
K_COLOR EQU $80         ; C: engine sound on or off

TITLE   EQU 0           ; states
RACE    EQU 1
CRASH   EQU 2
DONE    EQU 3
OVER    EQU 4
READY   EQU 5

FUELUSE EQU 70          ; of 65536, per picture: 47 s
HEART   EQU $4000       ; what a heart gives

OX      EQU 0           ; others: left side + OFFX, 8.8
OY      EQU 2           ; dots below the road's upper edge, 0 = next to it
OAIM    EQU 3           ; where it is going to
OSP     EQU 4           ; speed, 8.8
KIND    EQU 6           ; 0: free
HIT     EQU 7           ; it has been touched
OLEN    EQU 8
OFFX    EQU 32
NOTHERS EQU 6           ; the first is for a heart, the second for oil
CAR     EQU 1           ; kinds
TRUCK   EQU 2
WEAVER  EQU 3
OIL     EQU 4
LIFE    EQU 5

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

way     RMB 2           ; the world's column at the left of the view, 8.8
speed   RMB 2
py      RMB 2           ; our car's top row of dots, 8.8
skidt   RMB 1           ; it skids for so many pictures, in this direction
skidv   RMB 2
moved   RMB 1           ; dots gone in this picture
inp     RMB 1           ; the keys that drive
force   RMB 2
frames  RMB 1

newcol  RMB 1           ; making the road: the next column
upper   RMB 1           ; its upper edge there, and where that goes to
aim     RMB 1
width   RMB 1
range   RMB 1           ; places for the upper edge
roadp   RMB 2           ; pictures of this width
slope   RMB 1           ; columns for a step of one dot
slopec  RMB 1
runl    RMB 1           ; columns until the next bend

state   RMB 1
timer   RMB 1           ; pictures left in this state
stage   RMB 1
score   RMB 2
best    RMB 2
fuel    RMB 2
dist    RMB 2           ; to the end of the stage
base    RMB 2           ; speed of the slowest others
gapmin  RMB 1           ; least distance between two others
gap     RMB 2
trucks  RMB 1           ; of 256: a truck, and more than this: a weaver
weavers RMB 1
heartd  RMB 2           ; distance to the next heart, and between two
hearts  RMB 2
oild    RMB 2           ; to the next oil
oils    RMB 2
seed    RMB 2
silent  RMB 1           ; engine off
engnote RMB 8
others  RMB NOTHERS*OLEN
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
        BSR makecopy
        LDD #0
        STD best
        STD score
        STD way
        STAA silent
        STAA skidt
        STAA frames
        STAA gohit
        LDD FRC
        ORAB #1
        STD seed
        JSR title
        LDD clock
        STD turnt
        BRA loop

; The instructions that copy a part of ring to buf: for each row of bytes
; LDD 0,X; STD buf+2; LDD 2,X; STD buf+4 and so on, and RTS.
makecopy LDD #buf+2
        STD dest
        LDX #copy
        LDAA #4
        STAA cntr
mk_1    CLR cnt
mk_2    LDAA #$EC               ; LDD cnt,X
        LDAB cnt
        STD 0,X
        LDAA #$FD               ; STD dest
        STAA 2,X
        LDD dest
        STD 3,X
        ADDD #2
        STD dest
        LDAB #5
        ABX
        LDAB cnt
        ADDB #2
        STAB cnt
        CMPB #VIEW
        BNE mk_2
        LDAA #$39               ; RTS
        STAA 0,X
        INX
        LDD dest
        ADDD #STRIDE-VIEW
        STD dest
        DEC cntr
        BNE mk_1
        RTS

; ------------------------------------------------------------ the pictures
loop    INC frames
        JSR play
        JSR drive
        JSR traffic
        JSR newcols
background LDAB way             ; the road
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
        JSR pilot               ; the others: it drives itself
        LDAB state
        CMPB #DONE
        BEQ pl_done
        CMPB #READY
        BEQ pl_ready
pl_go   TST gohit
        BEQ pl_ret
        JMP newgame
pl_done DEC timer
        BNE pl_ret
        INC stage
        JMP newstage
pl_ready DEC timer
        BNE pl_ret
        CLR msg
        LDAA #RACE
        STAA state
pl_ret  RTS
pl_crash CLR inp
        BSR burn
        DEC timer
        BNE pl_ret
        CLR msg
        LDAA #RACE
        STAA state
        JMP middle              ; back on the road
pl_over CLR inp
        LDAA timer
        BEQ pl_ov2
        CLR gohit
        DEC timer
        RTS
pl_ov2  LDAA frames             ; the score, and now and then: press space
        ANDA #63
        BNE pl_go
        LDAA frames
        LDX #m_space
        BITA #64
        BNE pl_ov3
        LDX #m_score
        JSR message
        LDX #line+6
        LDD score
        JSR dec5
        LDX #line+17
        LDD best
        JSR dec5
        BRA pl_go
pl_ov3  JSR message
        BRA pl_go

burn    LDD fuel
        SUBD #FUELUSE
        BCC bu_1
        LDD #0
bu_1    STD fuel
        RTS

pl_race CLR gohit
        BSR burn
        LDD fuel
        BNE ra_2
        LDAA inp                ; empty: it rolls to a stop
        ANDA #255-K_RIGHT
        STAA inp
        LDD speed
        SUBD #$0020
        BCC ra_2
        LDX #m_fuel
        JSR message
        LDX #s_over
        JSR sound
        LDD score
        SUBD best
        BLS go_1
        LDD score
        STD best
go_1    LDAA #OVER
        LDAB #60
        STD state
        RTS
ra_2    LDAA fuel
        CMPA #40
        BCC ra_3
        LDAA frames
        ANDA #31
        BNE ra_3
        LDX #s_low
        JSR sound
ra_3    LDD dist
        BNE ra_ret
        LDX #m_done             ; the end of the stage
        BSR stagemsg
        LDX #s_done
        JSR sound
        BSR nobody
        LDD #500
        BSR points
        LDAA #DONE
        LDAB #60
        STD state               ; and timer
ra_ret  RTS

points  ADDD score
        BCC po_1
        LDD #$FFFF
po_1    STD score
        RTS

; A message with the stage's number.
stagemsg JSR message
        LDAB stage
        CLRA
        LDX #line+6
        JMP dec2

nobody  LDX #others
        LDAB #OLEN
no_1    CLR KIND,X
        ABX
        CPX #others+NOTHERS*OLEN
        BNE no_1
        RTS

title   LDD #0                  ; TITLE, no timer
        STD state
        STAA stage
        LDD #$0400
        STD speed
        LDD #$FFFF
        STD fuel
        LDX #m_title
        JSR message
        BRA setstage

newgame LDD #$FFFF
        STD fuel
        LDD #0
        STD score
        STD speed
        LDAA #1
        STAA stage
newstage LDX #m_stage
        BSR stagemsg
        LDAA #READY
        LDAB #45
        STD state
        CLR gohit
        LDX #s_start
        JSR sound
; What depends on the stage; from the tenth on it stays the same.
setstage BSR nobody
        LDD #$FEFE              ; the panel anew
        STD shown
        STD shown+2
        LDAB stage
        CMPB #10
        BCS ss_1
        LDAB #10
ss_1    STAB cnt
        LDX #widths             ; the road: width, places, slope
        ABX
        ABX
        LDD 0,X
        STAB slope
        STAA width
        NEGA
        ADDA #31
        STAA range
        LDX #road24
        LDAB width
        CMPB #24
        BEQ ss_2
        LDX #road22
        CMPB #22
        BEQ ss_2
        LDX #road20
ss_2    STX roadp
        LDAB cnt                ; the others
        LDAA #12
        MUL
        ADDD #$0300
        STD base
        LDAA cnt
        ASLA
        NEGA
        ADDA #46
        STAA gapmin
        LDAB cnt
        LDAA #6
        MUL
        ADDB #20
        STAB trucks
        LDAB cnt
        LDAA #14
        MUL
        ADDB trucks
        STAB weavers
        LDAB cnt                ; distances
        LDAA #200
        MUL
        ADDD #6800
        STD dist
        LDAB cnt
        LDAA #60
        MUL
        ADDD #860
        STD hearts
        LDD #300
        STD heartd
        LDAB cnt
        LDAA #40
        MUL
        STD force
        LDD #960
        SUBD force
        STD oils
        STD oild
        LDD #$2000
        STD gap
; A straight road all over the view, our car in the middle of it.
        LDAA range
        LSRA
        STAA upper
        STAA aim
        LDAA slope
        STAA slopec
        LDAA #AHEAD+40
        STAA runl
        LDAA way
        STAA newcol
        JSR newcols
middle  CLR skidt
        LDAB #MYX+6
        JSR edgeat
        LDAB width
        LSRB
        ABA
        SUBA #3
        CLRB
        STD py
        RTS

widths  FCB 24,6, 24,6, 24,6, 24,5, 22,6, 22,5, 22,5, 20,5, 20,5, 20,4, 20,4

; Steers by itself, to the middle of the road, and does not stop. Changes
; nothing if the car stands still at the start.
pilot   CLR inp
        LDD speed
        BEQ pi_ret
        LDAB #MYX+14
        JSR edgeat
        LDAB width
        LSRB
        ABA
        SUBA #3
        SUBA py
        BEQ pi_2
        LDAB #K_UP
        BCS pi_1
        LDAB #K_DOWN
pi_1    STAB inp
pi_2    LDAA speed
        CMPA #4
        BCC pi_ret
        LDAA inp
        ORAA #K_RIGHT
        STAA inp
pi_ret  RTS

; The road's upper edge, in A, at column B of the view.
edgeat  ADDB way
        ANDB #127
        LDX #edge
        ABX
        LDAA 0,X
        RTS

crash   LDAA state
        CMPA #RACE
        BNE cr_ret
        LDX #m_crash
        JSR message
        LDX #s_crash
        JSR sound
        JSR nobody
        LDD #0
        STD speed
        LDAA #CRASH
        LDAB #32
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

; ------------------------------------------------------------- the road
; Makes columns until there are AHEAD of them, from way on.
newcols LDAA newcol
        SUBA way
        CMPA #AHEAD
        BCC cr_ret
        LDAA upper
        CMPA aim
        BEQ nc_run
        DEC slopec
        BNE nc_put
        LDAB slope
        STAB slopec
        CMPA aim
        BCS nc_1
        DECA
        DECA
nc_1    INCA
        STAA upper
        BRA nc_put
nc_run  DEC runl                ; straight on for a while, then another place
        BNE nc_put
        BSR random
        ANDA #63
        ADDA #12
        STAA runl
        BSR random
        LDAB range
        MUL
        STAA aim
        LDAA upper
nc_put  LDAB newcol
        ANDB #127
        PSHB
        LDX #edge
        ABX
        STAA 0,X
        ASLA                    ; its picture: 4 bytes
        ASLA
        ASLA
        ASLA
        LDAB newcol
        ANDB #31
        LDX #variant
        ABX
        ADDA 0,X
        TAB
        LDX roadp
        ABX
        LDD 0,X
        STD dx
        LDD 2,X
        STD force
        PULB
        LDX #ring
        ABX
        LDAA dx
        STAA 0,X
        STAA 128,X
        XGDX
        ADDD #256
        XGDX
        LDAA dx+1
        STAA 0,X
        STAA 128,X
        XGDX
        ADDD #256
        XGDX
        LDAA force
        STAA 0,X
        STAA 128,X
        XGDX
        ADDD #256
        XGDX
        LDAA force+1
        STAA 0,X
        STAA 128,X
        INC newcol
        JMP newcols

; ------------------------------------------------------------- driving
drive   LDD speed
        LDAA inp
        BITA #K_LEFT
        BEQ dr_1
        LDD speed
        SUBD #48
        BRA dr_2
dr_1    BITA #K_RIGHT
        BNE dr_3
        LDD speed               ; without a key it slows down a little
        SUBD #6
dr_2    BCC dr_4
        LDD #0
        BRA dr_4
dr_3    LDD speed
        ADDD #GAIN
        SUBD #TOP
        BCS dr_3a
        LDD #0
dr_3a   ADDD #TOP
dr_4    STD speed
        LDAB way                ; go
        STAB moved
        LDAB speed+1
        ADDD way
        STD way
        SUBA moved
        STAA moved
        TAB
        CLRA
        STD force
        LDD dist
        SUBD force
        BCC dr_5
        LDD #0
dr_5    STD dist
        LDD speed               ; steer, if it moves
        SUBD #$0040
        BCS dr_8
        LDAA inp
        BITA #K_UP
        BEQ dr_6
        LDD py
        SUBD #STEER
        STD py
dr_6    LDAA inp
        BITA #K_DOWN
        BEQ dr_7
        LDD py
        ADDD #STEER
        STD py
dr_7    LDAA skidt              ; skidding
        BEQ dr_8
        DEC skidt
        LDD py
        ADDD skidv
        STD py
dr_8    LDAA py                 ; not out of the picture
        CMPA #25
        BCS dr_10
        LDAB #0
        CMPA #200
        BCC dr_9
        LDAB #25
dr_9    TBA
        CLRB
        STD py
dr_10   LDAA state              ; against the edge, in front or behind?
        CMPA #RACE
        BNE dr_ret
        LDAB #MYX+10
        BSR touch
        LDAB #MYX+2
touch   JSR edgeat
        CMPA py                 ; its top row is on or above the edge
        BCC dr_crash
        ADDA width
        SUBA #6
        CMPA py                 ; or its bottom row on or below the other
        BCC dr_ret
dr_crash JMP crash
dr_ret  RTS

; ------------------------------------------------------------- the others
; What there is of each kind: where it touches our car, from its left side.
leastx  FCB 0,MYX-11+OFFX,MYX-19+OFFX,MYX-11+OFFX,MYX-7+OFFX,MYX-8+OFFX

traffic LDX #others
tr_1    LDAA KIND,X
        BNE tr_1a
        JMP tr_next
tr_1a   LDD OX,X
        ADDD OSP,X
        SUBD speed
        STD OX,X
        CMPA #12
        BCC tr_1b
        LDAA KIND,X             ; behind us: overtaken
        CLR KIND,X
        CMPA #OIL
        BCC tr_next2
        LDAA state
        CMPA #RACE
        BNE tr_next2
        LDD #20
        JSR points
tr_next2 JMP tr_next
tr_1b   CMPA #150
        BCS tr_1c
        CLR KIND,X
        JMP tr_next
tr_1c   LDAA KIND,X             ; sideways
        CMPA #OIL
        BCC tr_4
        LDAA OY,X
        CMPA OAIM,X
        BEQ tr_3
        LDAB HIT,X              ; fast when it has been hit
        BNE tr_2
        LDAB frames
        BITB #1
        BNE tr_4
tr_2    CMPA OAIM,X
        BCS tr_2a
        DEC OY,X
        BRA tr_4
tr_2a   INC OY,X
        BRA tr_4
tr_3    LDAA KIND,X
        CMPA #WEAVER
        BNE tr_4
        LDAA HIT,X
        BNE tr_4
        JSR random              ; a weaver chooses another place at times
        CMPA #10
        BCC tr_4
        JSR place
        STAA OAIM,X
tr_4    LDAA state              ; does it touch us?
        CMPA #RACE
        BNE tr_next
        LDAA HIT,X
        BNE tr_next
        LDAA OX,X
        CMPA #MYX+11+OFFX
        BCC tr_next
        PSHX
        LDAB KIND,X
        LDX #leastx
        ABX
        CMPA 0,X
        PULX
        BCS tr_next
        JSR ypos
        SUBA py
        BPL tr_5
        NEGA
tr_5    CMPA #6
        BCC tr_next
        BSR touched
tr_next LDAB #OLEN
        ABX
        CPX #others+NOTHERS*OLEN
        BNE far_2
        JMP spawn
far_2
        JMP tr_1

touched LDAA KIND,X
        CMPA #TRUCK
        BNE to_1
        PSHX
        JSR crash
        PULX
        RTS
to_1    INC HIT,X
        CMPA #LIFE
        BEQ to_heart
        CMPA #OIL
        BEQ to_oil
        JSR ypos                ; a car: both go aside
        LDAB #10
        CMPA py
        BCC to_2
        LDAA OY,X               ; it is above us
        SUBA #5
        BCC to_1a
        CLRA
to_1a   STAA OAIM,X
        LDD #$0140
        BRA to_3
to_2    LDAA width
        SUBA #7
        LDAB OY,X
        ADDB #5
        CBA
        BCC to_2a
        TAB
to_2a   STAB OAIM,X
        LDD #-$0140
to_3    STD skidv
        LDAA #8
        STAA skidt
        LDD speed
        SUBD #$0100
        BCC to_4
        LDD #0
to_4    STD speed
        PSHX
        LDX #s_bump
to_snd  JSR sound
        PULX
        RTS
to_heart CLR KIND,X
        LDD fuel
        ADDD #HEART
        BCC to_5
        LDD #$FFFF
to_5    STD fuel
        LDD #50
        JSR points
        PSHX
        LDX #s_heart
        BRA to_snd
to_oil  JSR random
        LDAA #10
        STAA skidt
        TSTB
        BMI to_6
        LDD #$0160
        BRA to_7
to_6    LDD #-$0160
to_7    STD skidv
        PSHX
        LDX #s_skid
        BRA to_snd

; New ones at the right side, only in the race.
spawn   LDAA state
        CMPA #RACE
        BNE sp_ret
        LDD heartd              ; a heart
        SUBB moved
        SBCA #0
        BCC sw_1
        LDX #others
        LDAA #LIFE
        BSR still
        LDD hearts
sw_1    STD heartd
        LDAA stage              ; oil, from the second stage on
        CMPA #2
        BCS sw_3
        LDD oild
        SUBB moved
        SBCA #0
        BCC sw_2
        LDX #others+OLEN
        LDAA #OIL
        BSR still
        LDD oils
sw_2    STD oild
sw_3    LDD speed               ; one that drives, if we are faster
        SUBD base
        BCS sp_ret
        STD force
        LDD gap
        SUBD force
        STD gap
        BCC sp_ret
        LDX #others+2*OLEN
        LDAB #OLEN
sw_4    LDAA KIND,X
        BEQ sw_5
        ABX
        CPX #others+NOTHERS*OLEN
        BNE sw_4
sp_ret  RTS
sw_5    JSR random
        ANDA #31
        ADDA gapmin
        STAA gap
        JSR random
        LDAB #TRUCK
        CMPA trucks
        BCS sw_6
        INCB
        CMPA weavers
        BCS sw_6
        LDAB #CAR
sw_6    STAB KIND,X
        JSR random
        TAB
        ANDB #31
        CLRA
        ADDD base
        BRA sw_7
still   STAA KIND,X
        LDD #0
sw_7    STD OSP,X
        LDAA #VIEW+OFFX
        CLRB
        STD OX,X
        CLR HIT,X
        BSR place
        STAA OY,X
        STAA OAIM,X
        RTS

; A place on the road in A; leaves X alone.
place   JSR random
        LDAB width
        SUBB #8
        MUL
        INCA
        RTS

; The top row of dots of X, in A; leaves X alone.
ypos    PSHX
        LDAB OX,X
        SUBB #OFFX-5
        BCC yp_1
        CLRB
yp_1    LDAA OY,X
        ADDB way
        ANDB #127
        LDX #edge
        ABX
        ADDA 0,X
        INCA
        PULX
        RTS

; All figures: what lies on the road, the others, our car.
figs    LDX #others
fi_1    LDAA KIND,X
        BEQ fi_2
        PSHX
        LDAA OX,X
        SUBA #OFFX
        STAA postx
        BSR ypos
        LDAB KIND,X
        BSR figure
        PULX
fi_2    LDAB #OLEN
        ABX
        CPX #others+NOTHERS*OLEN
        BNE fi_1
        LDAA #MYX
        STAA postx
        CLRB                    ; mycar
        LDAA state
        CMPA #CRASH
        BNE fi_3
        LDAA frames
        ANDA #4
        BEQ fi_4
        LDAB #8                 ; bang
        BRA fi_4
fi_3    LDAA skidt
        BEQ fi_4
        LDAB #6                 ; up
        LDAA skidv
        BMI fi_4
        INCB                    ; down
fi_4    LDAA py
; Figure B at postx, top row A.
figure  LDX #figures
        ABX
        ABX
        ABX
        LDAB 2,X
        STAB height             ; its width, really
        INCLUDE "../lib/sprite.asm"

; ------------------------------------------------------------- messages
; The line at X, 22 characters, at the top of the view.
message STX sprp
        LDX #line
        STX bufp
        LDAB #2
        STAB msg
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
        RTS

; D as 5, 4, 3 or 2 digits at X.
dec5    STX dest
        LDX #powers
        BRA de_1
dec4    STX dest
        LDX #powers+2
        BRA de_1
dec3    STX dest
        LDX #powers+4
        BRA de_1
dec2    STX dest
        LDX #powers+6
de_1    STX powp
        CLR cnt
de_2    SUBD 0,X
        BCS de_3
        INC cnt
        BRA de_2
de_3    ADDD 0,X
        PSHB
        PSHA
        LDAA cnt
        ADDA #'0'
        LDX dest
        STAA 0,X
        INX
        STX dest
        PULA
        PULB
        LDX powp
        INX
        INX
        CPX #powers+10
        BNE de_1
        RTS
powers  FDB 10000,1000,100,10,1

        INCLUDE "../lib/text.asm"
;            0123456789012345678901
m_title FCB "   ROADY  PRESS SPACE "
m_space FCB " PRESS SPACE TO DRIVE "
m_stage FCB "STAGE 00   GET READY  "
m_done  FCB "STAGE 00   FINISHED   "
m_crash FCB "         CRASH        "
m_fuel  FCB "GAME OVER  OUT OF FUEL"
m_score FCB "SCORE 00000 BEST 00000"

; ---------------------------------------------------------------- sound
        INCLUDE "../lib/engine.asm"
s_bump  FDB 1500,40,2200,60,1200,40,0,0
s_skid  FDB 420,50,500,50,430,50,520,50,440,50,540,60,0,0
s_heart FDB 462,70,388,70,291,140,0,0
s_low   FDB 260,150,0,0
s_crash FDB 900,60,2400,80,1300,60,2700,120,1700,70,2900,160,2100,100,2950,300,0,0
s_start FDB 776,360,776,360,776,360,388,720,0,0
s_done  FDB 582,240,462,240,388,240,291,600,0,0
s_over  FDB 582,360,693,360,776,360,924,900,0,0

        INCLUDE "../lib/show.asm"

; --------------------------------------------------------------- the panel
; One of its four rows each time, if it has changed: score, speed, fuel, metres
; to the end of the stage.
panel   LDAB frames
        ANDB #3
        STAB pg
        BNE pa_1
        LDD score
        BRA pa_4
pa_1    CMPB #2
        BEQ pa_2
        BCC pa_3
        LDD speed               ; 0 to 384
        LSRD
        LSRD
        ANDB #$FE
        BRA pa_4
pa_2    LDAB fuel
        LSRB
        LSRB
        LSRB
        LSRB
        CLRA
        BRA pa_4
pa_3    LDD dist                ; metres: half the distance
        LSRD
pa_4    STD force
        LDAB pg
        LDX #shown
        ABX
        LDAA force+1
        CMPA 0,X
        BNE pa_5
        RTS
pa_5    STAA 0,X
        LDX #ptext
        LDAB pg
        BNE pa_6
        LDD force
        BSR pa_d5
        BRA pa_txt
pa_6    CMPB #2
        BEQ pa_fuel
        BCC pa_7
        LDD force
        JSR dec3
        LDAA #'K'
        LDAB #'M'
        STD ptext+3
        BRA pa_txt
pa_7    LDD force
        JSR dec4
        LDAA #'M'
        STAA ptext+4
        BRA pa_txt
pa_d5   JMP dec5
pa_fuel LDAA #'F'
        STAA 0,X
        STX sprp
        LDAA #1
        STAA cnt
        LDX #digits
        JSR puttextn
        LDAB force+1            ; 0 to 15 columns
        LDAA #16
        STAA cnt
pa_8    LDAA #$1F
        CMPB #255
        BNE pa_9
        LDAA #$11
        INCB
pa_9    STAA 0,X
        DECB
        INX
        DEC cnt
        BNE pa_8
        BRA pa_send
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
edge    EQU buf+4*STRIDE
ring    EQU edge+128
copy    EQU ring+1024
letters EQU copy+4*COPYLEN
memend  EQU letters+88
