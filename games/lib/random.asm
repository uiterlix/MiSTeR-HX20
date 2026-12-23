; Needs seed (2 bytes), not 0.

random  LDAA seed+1             ; A; leaves X alone
        LDAB #109
        MUL
        ADDB seed
        ADCA #0
        STD seed
        TBA
        RTS
