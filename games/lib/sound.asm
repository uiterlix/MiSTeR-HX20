; Sound in the background, for games in machine code on the HX-20.
;
; The slave CPU drives the buzzer. Its command $31 takes a pitch (half a
; period, in cycles of 614.4 kHz) and a length (units of 256 cycles, 0.417 ms)
; and plays the tone by itself, while the main CPU goes on; BASIC's SOUND uses
; $30, with lengths of 0.1 s. Handing over a tone takes about 3 ms, but the
; slave answers nothing before a tone has ended, so the next one has to wait.
; `sndtick` does that, from the clock.
;
; Needs: clock, the time (units of 0.417 ms) at which FRC was lastt. `sndinit`
; first; `sndtick` often.

SLAVE   EQU $FF19       ; ROM: byte A to the slave, waits for its answer
SLVEND  EQU $FF16       ; ROM: end of a slave command

sndp    RMB 2           ; the next note, 0: no more
sndend  RMB 2           ; when the note that sounds ends
sndon   RMB 1           ; one sounds

sndinit LDD #0
        STD sndp
        STAA sndon
        RTS

; Starts the notes at X, instead of what was to follow.
sound   STX sndp
sndtick LDAA sndon
        BEQ sn_idle
        LDD clock
        SUBD sndend
        BMI sn_ret
        CLR sndon
sn_idle LDX sndp
        BEQ sn_ret
        LDD 2,X
        BNE sn_note
        STD sndp                ; the end of the list
sn_ret  RTS
sn_note STD sndend              ; its length, for now
        INC sndon
        OIM #$10,$7C            ; as the ROM does for its own SOUND
        LDAA #$31
        JSR SLAVE
        LDAB #4
sn_byte LDAA 0,X
        INX
        PSHX
        PSHB
        JSR SLAVE
        PULB
        PULX
        DECB
        BNE sn_byte
        STX sndp
        AIM #$EF,$7C
        JSR SLVEND
        LDD FRC                 ; it has just begun: when does it end?
        SUBD lastt
        TAB
        CLRA
        ADDD clock
        ADDD #3
        ADDD sndend
        STD sndend
        RTS
