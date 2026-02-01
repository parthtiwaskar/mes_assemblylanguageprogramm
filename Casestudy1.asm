ORG 0000H

; ---------- Step 1: Create 100 = 10 × 10 ----------
MOV A,#10
MOV B,#10
MUL AB              ; A = 64H (100), B = 00H

; ---------- Step 2: Multiply 10 × 100 = 1000 ----------
MOV R0,A            ; Save 100
MOV A,#10
MOV B,R0
MUL AB              ; B:A = 03E8H (1000)

; ---------- Step 3: Add 67 → 1067 ----------
ADD A,#67           ; Add to low byte
JNC SKIP
INC B               ; Handle carry if any

SKIP:
; Final result:
; B = 04H
; A = 2BH   → 1067 decimal

END