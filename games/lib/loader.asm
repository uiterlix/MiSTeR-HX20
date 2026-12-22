; Turns a string of hex digits from the BASIC program into bytes. BASIC puts
; the address of the string's descriptor in `desc` and calls `hexin`.
        ORG LOADER
desc    RMB 2           ; length, address of the digits
dest    FDB $0A40       ; where the next byte goes
sum     FDB 0           ; of all bytes
hexin   LDX desc
        LDAB 0,X
        LDX 1,X
next    BSR digit
        ASLA
        ASLA
        ASLA
        ASLA
        PSHA
        BSR digit
        TSX
        ORAA 0,X        ; TSX: X = SP + 1, the byte pushed last
        INS
        LDX ptr
        PSHX
        LDX dest
        STAA 0,X
        INX
        STX dest
        PSHB
        TAB
        CLRA
        ADDD sum
        STD sum
        PULB
        PULX
        SUBB #2
        BNE next
        RTS
digit   LDAA 0,X
        INX
        STX ptr
        SUBA #'0'
        CMPA #9
        BLS dg1
        SUBA #7
dg1     RTS
ptr     RMB 2
