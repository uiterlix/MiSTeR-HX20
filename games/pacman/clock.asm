; To be called at least every 100 ms. The programs do so while they draw,
; so that no key press is lost.
tick    LDD FRC
        SUBD lastt
        PSHA
        CLRB
        ADDD lastt
        STD lastt
        PULB
        CLRA
        ADDD clock
        STD clock
        SUBD scant              ; the keys every 20 ms
        SUBD #48
        BMI ti_snd
        LDD clock
        STD scant
        BSR scankeys
ti_snd  JMP sndtick
