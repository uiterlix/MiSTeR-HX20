; As loader.asm, for longer programs: four characters from ; to z are three
; bytes. The length of a string is a multiple of four.
        ORG LOADER
desc    RMB 2           ; length, address of the characters
dest    FDB $0A40       ; where the next byte goes
sum     FDB 0           ; of all bytes
hexin   LDX desc
        LDAB 0,X
        LDX 1,X
        STX ptr
        LSRB
        LSRB
        STAB fours
next    BSR six                 ; aaaaaa bbbbbb cccccc dddddd
        ASLA
        ASLA
        STAA high
        BSR six
        TAB
        LSRA
        LSRA
        LSRA
        LSRA
        BSR put                 ; aaaaaabb
        TBA
        ASLA
        ASLA
        ASLA
        ASLA
        STAA high
        BSR six
        TAB
        LSRA
        LSRA
        BSR put                 ; bbbbcccc
        TBA
        LDAB #64
        MUL
        STAB high
        BSR six
        BSR put                 ; ccdddddd
        DEC fours
        BNE next
        RTS
six     LDX ptr
        LDAA 0,X
        INX
        STX ptr
        SUBA #';'
        RTS
put     ORAA high               ; leaves B alone
        LDX dest
        STAA 0,X
        INX
        STX dest
        ADDA sum+1
        STAA sum+1
        BCC pu_1
        INC sum
pu_1    RTS
ptr     RMB 2
high    RMB 1
fours   RMB 1
