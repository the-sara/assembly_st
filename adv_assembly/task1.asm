 ORG 2000H         ;
        LD SP, 3FB0H      ; Initialize stack pointer;
        LD IX ,2500H;
        LD A, 35H
        PUSH AF; ; store temp at stack
        AND 0FH;
        ADD A,30H;
        LD (IX+1), A;
        POP AF;
        AND F0H;
	SRA A;
        SRA A;
        SRA A;
        SRA A;
        ADD A, 30H ; Convert to ASCII
        LD (IX+0), A ;
        HALT ; Stop execution