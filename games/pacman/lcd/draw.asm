; The LCD: walls, pills, figures, panel.

pg      RMB 1           ; row of bytes, 0-3
xs      RMB 1           ; first column
n       RMB 1           ; number of columns
chip    RMB 1
col     RMB 1
part    RMB 1
ctl     RMB 1

fx      RMB 1           ; a figure: place, dots down from the byte's top
fy      RMB 1
pw      RMB 1           ; 2 to that power
two     RMB 1           ; it reaches into the next row of bytes
dst     RMB 2
fp      RMB 2
lo      RMB 1
hi      RMB 1
masklo  RMB 1
maskhi  RMB 1
pgend   RMB 1
wide    RMB 1

; Address in scr of row A, column B (-128 to 127) in X.
colptr  PSHB
        LDAB #240
        MUL
        ADDD #scr
        XGDX
        PULB
        ABX
        TSTB
        BPL co_ret
        XGDX
        DECA
        XGDX
co_ret  RTS

; Sends n bytes of row pg, from column xs, from scr to the LCD. The ROM's
; interrupts use the same registers, so they wait meanwhile: 3 ms at most.
span    LDAA pg
        LDAB xs
        BSR colptr
sp_1    LDAA #1                 ; which chip?
        LDAB xs
sp_2    CMPB #40
        BCS sp_3
        SUBB #40
        INCA
        BRA sp_2
sp_3    STAA chip
        LDAA #40
        SBA
        CMPA n
        BLS sp_4
        LDAA n
sp_4    STAA part
        LDAA pg
        LSRA
        BCC sp_5
        ORAB #$40               ; its lower row of bytes
sp_5    TSTA
        BEQ sp_6
        LDAA chip               ; the lower three chips
        ADDA #3
        STAA chip
sp_6    ORAB #$80
        STAB col
        LDAA n
        SUBA part
        STAA n
        LDAA xs
        ADDA part
        STAA xs
        SEI
        LDAA LCDSHAD
        ANDA #$F0
        ORAA chip
        STAA ctl
        ORAA #$08
        STAA LCDCTL             ; chip, command
        LDAA #$64               ; write from this column on
        BSR lcdout
        LDAA col
        BSR lcdout
        BSR ready
        LDAA ctl
        STAA LCDCTL             ; data
sp_7    LDAA 0,X
        INX
        STAA LCDDATA
sp_8    TST KRTN89
        BPL sp_8
        LDD LCDDATA             ; eight clocks
        LDD LCDDATA
        LDD LCDDATA
        LDD LCDDATA
        DEC part
        BNE sp_7
        BSR ready
        LDAA ctl
        ANDA #$F0
        ORAA #$08               ; no chip
        STAA LCDSHAD
        STAA LCDCTL
        CLI
        LDAA n
        BEQ sp_9
        JMP sp_1
sp_9    RTS
lcdout  STAA LCDDATA
        BSR ready
        LDD LCDDATA
        LDD LCDDATA
        LDD LCDDATA
        LDD LCDDATA
        RTS
ready   TST KRTN89
        BPL ready
        RTS

; ------------------------------------------------------------ everything
drawall CLR pg
da_1    LDAA pg                 ; the walls into bg
        LDAB #MAZEW
        MUL
        ADDD #mazebits
        STD fp
        LDAA pg
        CLRB
        JSR colptr
        LDAB #MAZEW
da_2    PSHX
        LDX fp
        LDAA 0,X
        INX
        STX fp
        PULX
        STAA 120,X
        INX
        DECB
        BNE da_2
        INC pg
        LDAA pg
        CMPA #4
        BNE da_1
        CLR cnt                 ; the pills
da_3    LDX #pill
        LDAB cnt
        ABX
        LDAA 0,X
        BEQ da_5
        PSHA
        LDAB cnt
        TBA
        ANDA #15
        LSRB
        LSRB
        LSRB
        LSRB
        BSR pillat
        PULA
        DECA
        BNE da_4
        LDAA lo                 ; a dot
        ORAA 121,X
        STAA 121,X
        BRA da_5
da_4    LDAA hi                 ; 3 x 3
        ORAA 120,X
        STAA 120,X
        LDAA hi
        ORAA 121,X
        STAA 121,X
        LDAA hi
        ORAA 122,X
        STAA 122,X
da_5    INC cnt
        LDAA cnt
        CMPA #W*H
        BNE da_3
        CLR pg                  ; all of it into scr
da_6    LDAA pg
        CLRB
        JSR colptr
        LDAB #MAZEW
da_7    LDAA 120,X
        STAA 0,X
        INX
        DECB
        BNE da_7
        LDAB #120-MAZEW         ; and nothing beside it
da_8    CLR 0,X
        INX
        DECB
        BNE da_8
        BSR whole
        BNE da_6
        LDAA #HIDDEN            ; no figure is on the LCD now
        STAA ents+OX
        STAA ents+RECORD+OX
        STAA ents+2*RECORD+OX
        STAA ents+3*RECORD+OX
        JSR render
        JSR showscor
        JSR showhigh
        JMP showlife

; Row pg to the LCD, and on to the next; Z set after the last.
whole   CLR xs
        LDAA #120
        STAA n
        JSR span
        INC pg
        LDAA pg
        CMPA #4
        RTS

; The pill of cell A,B: X = the column left of its middle, lo = the bit of its
; middle row, hi = of all three rows.
pillat  PSHA
        LDAA #CELL
        MUL
        ADDB #3
        PSHB
        ANDB #7
        LDX #pow2
        ABX
        LDAB 0,X
        STAB lo
        TBA
        ASLA
        ORAA lo
        LSRB
        ABA
        STAA hi
        PULB
        LSRB
        LSRB
        LSRB
        PULA
        PSHB
        LDAB #CELL
        MUL
        ADDB #2
        PULA
        JMP colptr

; The pill of cell A,B is gone.
unpill  BSR pillat
        COM hi
        LDAB #3
un_1    LDAA 120,X
        ANDA hi
        STAA 120,X
        INX
        DECB
        BNE un_1
        RTS

; Black for white in the maze.
invert  CLR pg
in_1    LDAA pg
        CLRB
        JSR colptr
        LDAB #MAZEW
in_2    COM 0,X
        INX
        DECB
        BNE in_2
        BSR whole
        BNE in_1
        RTS

; --------------------------------------------------------------- figures
; From one picture to the next: take the figures away in memory, put them in
; their new places, and send what lies around the old and the new place.
render  LDX #ents
re_1    STX me
        LDD OX,X
        JSR erase
        LDX me
        LDAB #RECORD
        ABX
        CPX #ents+4*RECORD
        BNE re_1
        LDX #ents
re_2    STX me
        JSR put
        LDX me
        LDAB #RECORD
        ABX
        CPX #ents+4*RECORD
        BNE re_2
        LDX #ents
re_3    STX me
        LDAA SX,X
        SUBA OX,X
        ADDA #7
        CMPA #15
        BCS re_near
        LDD OX,X                ; far apart: one after the other
        STD fx
        LDAA #5
        STAA wide
        TBA
        BSR rect
        LDX me
        LDD SX,X
        STD fx
        LDAA #5
        STAA wide
        TBA
        BSR rect
        BRA re_6
re_near SUBA #7                 ; from the left one to the right one
        LDAB OX,X
        TSTA
        BPL re_4
        LDAB SX,X
        NEGA
re_4    STAB fx
        ADDA #5
        STAA wide
        LDAA OY,X               ; from the upper to the lower one
        LDAB SY,X
        CBA
        BCS re_5
        STAB fy
        BSR rect
        BRA re_6
re_5    STAA fy
        TBA
        BSR rect
re_6    LDX me
        LDD SX,X
        STD OX,X
        LDAB #RECORD
        ABX
        CPX #ents+4*RECORD
        BNE re_3
        RTS

; Sends `wide` columns from fx (may be negative), as far as they are in the
; maze: the bytes with a figure at fy, to one at A.
rect    ADDA #4
        LSRA
        LSRA
        LSRA
        STAA pgend
        LDAA fy
        LSRA
        LSRA
        LSRA
        STAA pg
        LDAA fx
        BPL rc_1
        ADDA wide
        BLE rc_ret
        STAA wide
        CLR fx
rc_1    LDAA #MAZEW
        SUBA fx
        BLS rc_ret
        CMPA wide
        BCC rc_2
        STAA wide
rc_2    LDAA fx
        STAA xs
        LDAA wide
        STAA n
        JSR span
        LDAA pg
        INC pg
        CMPA pgend
        BCS rc_2
rc_ret  RTS

; Prepares for the figure at A,B: fx, pw, two, dst.
at      STAA fx
        STAB fy
        ANDB #7
        CLR two
        CMPB #4
        BCS at_1
        INC two
at_1    LDX #pow2
        ABX
        LDAA 0,X
        STAA pw
        LDAA fy
        LSRA
        LSRA
        LSRA
        LDAB fx
        JSR colptr
        STX dst
        LDAA #5
        STAA cnt
        RTS

erase   BSR at
        BSR er_row
        LDAA two
        BEQ er_ret
        LDAA fx                 ; the next row of bytes
        SUBA #5
        STAA fx
        LDX dst
        LDAB #240
        ABX
er_row  LDAB #5
er_1    LDAA fx
        CMPA #MAZEW
        BCC er_2
        LDAA 120,X
        STAA 0,X
er_2    INX
        INC fx
        DECB
        BNE er_1
er_ret  RTS

put     LDAA SPR,X              ; the figure of X = me
        LDAB #5
        MUL
        ADDD #figs
        STD fp
        LDD SX,X
        BSR at
        LDAA #31                ; its square is cleared first
        LDAB pw
        MUL
        COMA
        COMB
        STAA maskhi
        STAB masklo
pu_1    LDX fp
        LDAA 0,X
        INX
        STX fp
        LDAB pw
        MUL
        STAA hi
        STAB lo
        LDX dst
        LDAA fx
        CMPA #MAZEW
        BCC pu_2
        LDAA 0,X
        ANDA masklo
        ORAA lo
        STAA 0,X
        LDAA two
        BEQ pu_2
        LDAA 240,X
        ANDA maskhi
        ORAA hi
        STAA 240,X
pu_2    INX
        STX dst
        INC fx
        DEC cnt
        BNE pu_1
        RTS
pow2    FCB 1,2,4,8,16,32,64,128

; ----------------------------------------------------------------- panel
; Characters go one dot below the top of a row of bytes. text: B characters
; from X at column A of row pg.
text    STX fp
        STAA fx
        STAB cnt
        STAB n
        TAB
        LDAA pg
        JSR colptr
        STX dst
tx_1    LDX fp
        LDAA 0,X
        INX
        STX fp
        BSR glyph
        DEC cnt
        BNE tx_1
tx_send LDAA fx
        STAA xs
        LDAA n
        ASLA
        ASLA
        STAA n
        JMP span

; Character A at dst.
glyph   LDX #blank
        SUBA #'0'
        BCS gl_2                ; a space
        CMPA #10
        BCS gl_1
        SUBA #7
gl_1    LDAB #3
        MUL
        ADDD #font
        XGDX
gl_2    LDAA 0,X
        LDAB 1,X
        PSHA
        LDAA 2,X
        LDX dst
        ASLB
        STAB 1,X
        ASLA
        STAA 2,X
        PULA
        ASLA
        STAA 0,X
        CLR 3,X
        LDAB #4
        ABX
        STX dst
        RTS
blank   FCB 0,0,0

; B bytes BCD from X at column A of row pg.
bcd     STX fp
        STAA fx
        STAB cnt
        ASLB
        STAB n
        TAB
        LDAA pg
        JSR colptr
        STX dst
bc_1    LDX fp
        LDAA 0,X
        LSRA
        LSRA
        LSRA
        LSRA
        ADDA #'0'
        BSR glyph
        LDX fp
        LDAA 0,X
        INX
        STX fp
        ANDA #15
        ADDA #'0'
        BSR glyph
        DEC cnt
        BNE bc_1
        BRA tx_send

showscor LDX #score
        LDAA #0
        BRA sh_1
showhigh LDX #high
        LDAA #1
sh_1    STAA pg
        LDAA #PX
        LDAB #3
        BRA bcd

; Two lines of six characters from X, where else the level and the lives are.
message PSHX
        LDAA #2
        STAA pg
        LDAA #PX
        LDAB #6
        JSR text
        PULX
        LDAB #6
        ABX
        INC pg
        LDAA #PX
        JMP text

showlife LDX #t_level
        LDAA #2
        STAA pg
        LDAA #PX
        LDAB #4
        JSR text
        LDX #levbcd
        LDAA #PX+16
        LDAB #1
        JSR bcd
        INC pg                  ; Pac-Mans left, not the one that plays
        LDAA pg
        LDAB #PX
        JSR colptr
        LDAB #24
sl_1    CLR 0,X
        INX
        DECB
        BNE sl_1
        LDAA lives
        DECA
        BEQ sl_4
        STAA cnt
        LDAA pg
        LDAB #PX
        JSR colptr
        STX dst
sl_2    LDX #figs+5*F_RIGHT2
        STX fp
        LDAB #5
sl_3    LDX fp
        LDAA 0,X
        INX
        STX fp
        ASLA
        LDX dst
        STAA 0,X
        INX
        STX dst
        DECB
        BNE sl_3
        INX
        INX
        STX dst
        DEC cnt
        BNE sl_2
sl_4    LDAA #PX
        STAA xs
        LDAA #24
        STAA n
        JMP span
