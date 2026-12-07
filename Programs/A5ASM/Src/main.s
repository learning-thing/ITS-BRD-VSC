;******************** (C) COPYRIGHT HAW-Hamburg ********************************
;* File Name          : main.s
;* Author             : Silke Behn	
;* Version            : V1.0
;* Date               : 01.06.2021
;* Description        : This is a simple main.
;*******************************************************************************
    EXTERN initITSboard
    EXTERN lcdPrintS            ;Display ausgabe
    EXTERN GUI_init
;	EXTERN TP_Init

;********************************************
; Data section, aligned on 4-byte boundery
;********************************************
	
	AREA MyData, DATA, align = 2, READWRITE
IstPrim    FILL  1001,0x1,0x1
MaxPrim    DCW   1001
Ergebnisse SPACE 1001,0x1

;********************************************
; Code section, aligned on 8-byte boundery
;********************************************

	AREA |.text|, CODE, READONLY, ALIGN = 3
;--------------------------------------------
; main subroutine
;--------------------------------------------
	EXPORT main [CODE]
	
main	PROC
        BL initITSboard


;r0 schleifenvariable (check)
;r1 {random temp}
;r2 istPrim
;r3 maximum
;r4 istPrim[i]
;r5 schleifenvariable (i = check*check)

;--------------------------- SIEB
		ldr r2,=IstPrim
for1    mov r0,#0x2
		ldr r3,=MaxPrim
		ldrh r3,[r3]
until1  cmp r0,r3   ; check < maximum
		bhs enddo1  ; ZERO FLAG
do1     
if1
		ldrb r4,[r2,r0] ; istPrim[i]
		cmp  r4,#0x1     ; istPrim[i] == 1
		beq  then1      ; if (istPrim[check]) 
		bne  else1      ; else
		mod
then1
for2   
		mov r5,r0
        mul r5,r5 ; i = check * check
until2
		cmp r5,r3     ; i < maximum 
		bhs enddo2
do2
		mov  r1,#0x0
		strb r1,[r2,r5] ; istPrim[i] = false
step2
		add r5,r0 ; i += check
		bl until2
enddo2

else1
endif1
		bl step1
step1   add r0,#0x1
		bl  until1
enddo1  


;--------------------------- Abspeichern
; r0 i
; r2 istPrim
; r1 foundCount (foundCount Offset/2)
; r4 istPrim[i]
; r6 ergebnisse
		ldr r6,=Ergebnisse
for3    mov r0,#02
		mov r1,#0x0
until3	cmp r0,r3
		bhs enddo3
do3
if2 	ldrb r4,[r2,r0] ; if isPrim[i]
		cmp r4,#0x1
		beq then2
		bne else2 
then2
		strh r0,[r6,r1]; ergebnisse[foundCount] = i
		add r1,#0x2    ; foundcount += 1
else2
endif2
step3
	add r0,#0x1
	bl until3
enddo3

forever b forever
		ENDP
		ALIGN
		END