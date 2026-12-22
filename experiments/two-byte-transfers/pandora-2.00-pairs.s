        .org H'F01B9A
pairs:  CMPQB 2, R0
        BEQ l2go
        CMPQB 3, R0
        BEQ l3go
        JUMP @H'F0056D

l2go:   MOVD R2, TOS
        MOVD R3, TOS
        MOVD @H'30, R1
        MOVB 0(R1), R2
        MOVB 1(R1), R3
        ADDR l2nmi, @H'38
        SPRD SP, R0
l2sync: CMPQB 0, @-4
        BLE l2sync
        CMPQB 0, @-2
        BR l2wait
l2nmi:
        MOVB R2, @-6
        MOVB R3, @-6
        ADJSPB -8
        ADDQD 2, R1
        MOVB 0(R1), R2
        MOVB 1(R1), R3
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
l2wait:
        CMPQB 0, @-4
        BGT l2end
        CMPQB 0, @-16
        BGT l2end
        CMPQB 0, @-4
        BGT l2end
        CMPQB 0, @-16
        BGT l2end
        CMPQB 0, @-4
        BGT l2end
        CMPQB 0, @-16
        BGT l2end
        CMPQB 0, @-4
        BGT l2end
        CMPQB 0, @-16
        BGT l2end
        CMPQB 0, @-4
        BGT l2end
        CMPQB 0, @-16
        BGT l2end
        CMPQB 0, @-4
        BGT l2end
        CMPQB 0, @-16
        BGT l2end
        CMPQB 0, @-4
        BGT l2end
        CMPQB 0, @-16
        BGT l2end
        CMPQB 0, @-4
        BGT l2end
        CMPQB 0, @-16
        BGT l2end
        BR l2wait
l2end:  ADDR @H'F00596, @H'38
        BR lend

l3go:   MOVD R2, TOS
        MOVD R3, TOS
        MOVD @H'30, R1
        ADDR l3nmi, @H'38
        SPRD SP, R0
l3sync: CMPQB 0, @-4
        BLE l3sync
        CMPQB 0, @-2
        BR l3wait
l3nmi:
        MOVB @-6, R2
        MOVB @-6, R3
        ADJSPB -8
        MOVB R2, 0(R1)
        MOVB R3, 1(R1)
        ADDQD 2, R1
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
l3wait:
        CMPQB 0, @-4
        BGT l3end
        CMPQB 0, @-16
        BGT l3end
        CMPQB 0, @-4
        BGT l3end
        CMPQB 0, @-16
        BGT l3end
        CMPQB 0, @-4
        BGT l3end
        CMPQB 0, @-16
        BGT l3end
        CMPQB 0, @-4
        BGT l3end
        CMPQB 0, @-16
        BGT l3end
        CMPQB 0, @-4
        BGT l3end
        CMPQB 0, @-16
        BGT l3end
        CMPQB 0, @-4
        BGT l3end
        CMPQB 0, @-16
        BGT l3end
        CMPQB 0, @-4
        BGT l3end
        CMPQB 0, @-16
        BGT l3end
        CMPQB 0, @-4
        BGT l3end
        CMPQB 0, @-16
        BGT l3end
        BR l3wait
l3end:  ADDR @H'F005A4, @H'38
        BR lend

lend:   MOVD R1, @H'30
        LPRW MOD, H'20
        LPRD SB, @H'20
        LPRD SP, R0
        MOVD TOS, R3
        MOVD TOS, R2
        JUMP @H'F00575
