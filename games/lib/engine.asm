; An engine with three gears, from speed (0 to 6*256). To be called for every
; picture. Needs sound.asm, silent (not 0: off), state (0 and CRASH: quiet),
; force (2 bytes) and engnote (8).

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
