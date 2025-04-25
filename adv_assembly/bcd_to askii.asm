        ORG 3400H          ; Store subroutine at 2000H
        LD IX ,2500H;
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