;************************************************
;* Beginn der globalen Daten *
;************************************************
                   AREA MyData, DATA, align = 2


;***********************************************
;* Beginn des Programms *
;************************************************
    AREA |.text|, CODE, READONLY, ALIGN = 3
; ----- S t a r t des Hauptprogramms -----
                EXPORT main
                EXTERN initITSboard
main            PROC
                bl    initITSboard                 ; HW Initialisieren


                mov     r1,#20
                mov     r2,#2
schleife
                cmp     r2,r1
                bgt     ende 

                add     r2,r2,#2
                b       schleife
ende
forever         b   forever                         ; Anw-26
                ENDP
                END