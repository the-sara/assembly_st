        ORG 2000H          ; Store subroutine at 2000H
        LD IX ,2500H;
HEX_TO_ASCII:
        PUSH AF            ; Store original value
        AND 0FH            ; Extract lower nibble
        ADD A, 30H         ; Convert to ASCII
        LD (IX+1), A       ; Store lower nibble ASCII
        POP AF             ; Restore original value
        AND F0H            ; Extract upper nibble
        SRL A              ; Shift right to get upper nibble
        SRL A
        SRL A
        SRL A
        ADD A, 30H         ; Convert to ASCII
        LD (IX+0), A       ; Store upper nibble ASCII
        RET                ; Return to caller