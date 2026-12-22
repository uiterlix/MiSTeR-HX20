; The keyboard: held, the keys down now, and hits, those that went down.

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
