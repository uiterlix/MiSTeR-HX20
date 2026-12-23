; Bytes to the HX-20's LCD, straight to its controller chips: n bytes from X, to
; row of bytes pg (0-3) from column xs on; n and xs change. The ROM's
; interrupts use the same registers, so they wait meanwhile: 3 ms at most.
; The including program defines LCDCTL, LCDDATA, LCDSHAD and KRTN89, and has pg,
; xs, n, chip, col, part and ctl as variables.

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
