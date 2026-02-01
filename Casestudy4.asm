ORG 0000H

; -------- Make 41 --------

CLR A              ; A = 00H

; Make digit 4 in upper nibble
ORL A,#40H         ; A = 40H

; Make digit 1 in lower nibble
ORL A,#01H         ; A = 41H

MOV R1,A           ; Save "41" in R1


; -------- Make 18 --------

CLR A              ; A = 00H

; Make digit 1 in upper nibble
ORL A,#10H         ; A = 10H

; Ensure lower nibble is clean
ANL A,#0F0H        ; ✔ Correct mask syntax

; Make digit 8 in lower nibble
ORL A,#08H         ; A = 18H

; Final result:
; R1 = 41H
; A  = 18H

END