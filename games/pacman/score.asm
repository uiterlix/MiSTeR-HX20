; Score and high score, BCD. `showhigh` belongs to the program.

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
