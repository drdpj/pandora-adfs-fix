; OSGBPB test: write FILE from H'20000, then read it back to H'40000, in pieces of PIECE bytes.
        .org    H'1000
        .entry  start
start:  MOVD    H'80, R1
        BSR     open
        MOVD    R1, R7
        MOVD    H'20000, R6
        MOVQD   2, R1
        BSR     xfer
        MOVD    H'40, R1
        BSR     open
        MOVD    R1, R7
        MOVD    H'40000, R6
        MOVQD   4, R1
        BSR     xfer
        MOVB    'K', R1
        SVC
        .byte   4
        SVC
        .byte   17
open:   ADDR    name, R2
        MOVD    4, R3
        SVC
        .byte   11
        RET     0
xfer:   MOVD    R1, @H'3000
        MOVD    COUNT, @H'3004
x1:     MOVD    @H'3000, R1
        MOVD    R7, R2
        MOVD    R6, R3
        MOVD    PIECE, R4
        MOVQD   0, R5
        SVC
        .byte   15
        ADDD    PIECE, R6
        ADDQD   -1, @H'3004
        CMPQD   0, @H'3004
        BNE     x1
        MOVQD   0, R1
        MOVD    R7, R2
        SVC
        .byte   11
        RET     0
name:   .byte   'GOUT'
