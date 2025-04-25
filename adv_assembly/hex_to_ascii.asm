        ORG 2000H          ; Store subroutine at 2000H
        LD IX ,2500H;
HEX_TO_ASCII:
        PUSH AF            ; Store original value
        AND 0FH            ; Extract lower nibble
        ADD A, 30H         ; Convert to ASCII
	CP 3AH             ; Check if it's greater than '9'
        SBC A, 0           ; Subtract 0 if carry is set (no adjustment needed)
        DAA
        LD (IX+1), A       ; Store lower nibble ASCII
        POP AF             ; Restore original value
        AND F0H            ; Extract upper nibble
        SRL A              ; Shift right to get upper nibble
        SRL A
        SRL A
        SRL A
        ADD A, 30H         ; Convert to ASCII
	CP 3AH             ; Check if it's greater than '9'
        SBC A, 0           ; Subtract 0 if carry is set (no adjustment needed)
        DAA
        LD (IX+0), A       ; Store upper nibble ASCII
        RET                ; Return to caller

BCD_TO_ASCII:
        PUSH AF            ; Store original value
        AND 0FH            ; Extract lower nibble
        ADD A, 30H         ; Convert to ASCII
        LD (IX+1), A       ; Store lower nibble ASCII
        POP AF             ; Restore original value
        AND F0H            ; Extract upper nibble
        SRA A              ; Shift right to get upper nibble
        SRA A
        SRA A
        SRA A
        ADD A, 30H         ; Convert to ASCII
        LD (IX+0), A       ; Store upper nibble ASCII
        RET                ; Return to caller