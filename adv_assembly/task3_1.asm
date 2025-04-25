DSPMSG: EQU 04B3H ; Location for LCD display routine
CLRLCD: EQU 0480H ; Location for clear display routine
;

	ORG 2000H ; Set program location
	LD SP, 3FB0H ; Initialize stack pointer
LOOP:
	LD HL, MSG1 ; Set location for message 1
	CALL CLRLCD ; Clear LCD screen
	CALL DSPMSG ; Display message 1
	CALL DELAY1s ; Wait for a certain delay
	LD HL, MSG2 ; Set location for message 2

	CALL CLRLCD ; Clear LCD screen
	CALL DSPMSG ; Display message 2
	CALL DELAY1s ; Wait for a certain delay
	JR LOOP ; Loop to repeat the process
	HALT ;
	;
DELAY1s:PUSH DE ; Registers DE and AF are
	PUSH AF ; destroyed by this subroutine
	LD DE, 9000H ; Set the number of loops in DE
LOOP1s: DEC DE ;
	LD A, D ;
	OR E ; Test if DE=0
	JP NZ, LOOP1s ; Repeat loop1s if DE!=0
	POP AF ; Restore AF registers
	POP DE ; Restore DE registers
	RET ; Return from subroutine
	;
MSG1: DB 'Welcome to EE424', 00H ; Message 1
MSG2: DB 'Count: ?? s', 00H ; Message 2