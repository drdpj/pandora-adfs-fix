        .org H'F01000
save6:  MOVD R2, TOS
        MOVD R3, TOS
        ADDR 64(R1), R1
        ADDR 128(R1), R0
        MOVB -64(R1), R2
s6sync: CMPQB 0, @-4
        BLT s6sync
        CMPQB 0, @-2
s0:
        CMPQB 0, @-8
        BLT s0
        MOVB R2, @-6
        MOVB -63(R1), R2
s1:
        CMPQB 0, @-8
        BLT s1
        MOVB R2, @-6
        MOVB -62(R1), R2
s2:
        CMPQB 0, @-8
        BLT s2
        MOVB R2, @-6
        MOVB -61(R1), R2
s3:
        CMPQB 0, @-8
        BLT s3
        MOVB R2, @-6
        MOVB -60(R1), R2
s4:
        CMPQB 0, @-8
        BLT s4
        MOVB R2, @-6
        MOVB -59(R1), R2
s5:
        CMPQB 0, @-8
        BLT s5
        MOVB R2, @-6
        MOVB -58(R1), R2
s6:
        CMPQB 0, @-8
        BLT s6
        MOVB R2, @-6
        MOVB -57(R1), R2
s7:
        CMPQB 0, @-8
        BLT s7
        MOVB R2, @-6
        MOVB -56(R1), R2
s8:
        CMPQB 0, @-8
        BLT s8
        MOVB R2, @-6
        MOVB -55(R1), R2
s9:
        CMPQB 0, @-8
        BLT s9
        MOVB R2, @-6
        MOVB -54(R1), R2
s10:
        CMPQB 0, @-8
        BLT s10
        MOVB R2, @-6
        MOVB -53(R1), R2
s11:
        CMPQB 0, @-8
        BLT s11
        MOVB R2, @-6
        MOVB -52(R1), R2
s12:
        CMPQB 0, @-8
        BLT s12
        MOVB R2, @-6
        MOVB -51(R1), R2
s13:
        CMPQB 0, @-8
        BLT s13
        MOVB R2, @-6
        MOVB -50(R1), R2
s14:
        CMPQB 0, @-8
        BLT s14
        MOVB R2, @-6
        MOVB -49(R1), R2
s15:
        CMPQB 0, @-8
        BLT s15
        MOVB R2, @-6
        MOVB -48(R1), R2
s16:
        CMPQB 0, @-8
        BLT s16
        MOVB R2, @-6
        MOVB -47(R1), R2
s17:
        CMPQB 0, @-8
        BLT s17
        MOVB R2, @-6
        MOVB -46(R1), R2
s18:
        CMPQB 0, @-8
        BLT s18
        MOVB R2, @-6
        MOVB -45(R1), R2
s19:
        CMPQB 0, @-8
        BLT s19
        MOVB R2, @-6
        MOVB -44(R1), R2
s20:
        CMPQB 0, @-8
        BLT s20
        MOVB R2, @-6
        MOVB -43(R1), R2
s21:
        CMPQB 0, @-8
        BLT s21
        MOVB R2, @-6
        MOVB -42(R1), R2
s22:
        CMPQB 0, @-8
        BLT s22
        MOVB R2, @-6
        MOVB -41(R1), R2
s23:
        CMPQB 0, @-8
        BLT s23
        MOVB R2, @-6
        MOVB -40(R1), R2
s24:
        CMPQB 0, @-8
        BLT s24
        MOVB R2, @-6
        MOVB -39(R1), R2
s25:
        CMPQB 0, @-8
        BLT s25
        MOVB R2, @-6
        MOVB -38(R1), R2
s26:
        CMPQB 0, @-8
        BLT s26
        MOVB R2, @-6
        MOVB -37(R1), R2
s27:
        CMPQB 0, @-8
        BLT s27
        MOVB R2, @-6
        MOVB -36(R1), R2
s28:
        CMPQB 0, @-8
        BLT s28
        MOVB R2, @-6
        MOVB -35(R1), R2
s29:
        CMPQB 0, @-8
        BLT s29
        MOVB R2, @-6
        MOVB -34(R1), R2
s30:
        CMPQB 0, @-8
        BLT s30
        MOVB R2, @-6
        MOVB -33(R1), R2
s31:
        CMPQB 0, @-8
        BLT s31
        MOVB R2, @-6
        MOVB -32(R1), R2
s32:
        CMPQB 0, @-8
        BLT s32
        MOVB R2, @-6
        MOVB -31(R1), R2
s33:
        CMPQB 0, @-8
        BLT s33
        MOVB R2, @-6
        MOVB -30(R1), R2
s34:
        CMPQB 0, @-8
        BLT s34
        MOVB R2, @-6
        MOVB -29(R1), R2
s35:
        CMPQB 0, @-8
        BLT s35
        MOVB R2, @-6
        MOVB -28(R1), R2
s36:
        CMPQB 0, @-8
        BLT s36
        MOVB R2, @-6
        MOVB -27(R1), R2
s37:
        CMPQB 0, @-8
        BLT s37
        MOVB R2, @-6
        MOVB -26(R1), R2
s38:
        CMPQB 0, @-8
        BLT s38
        MOVB R2, @-6
        MOVB -25(R1), R2
s39:
        CMPQB 0, @-8
        BLT s39
        MOVB R2, @-6
        MOVB -24(R1), R2
s40:
        CMPQB 0, @-8
        BLT s40
        MOVB R2, @-6
        MOVB -23(R1), R2
s41:
        CMPQB 0, @-8
        BLT s41
        MOVB R2, @-6
        MOVB -22(R1), R2
s42:
        CMPQB 0, @-8
        BLT s42
        MOVB R2, @-6
        MOVB -21(R1), R2
s43:
        CMPQB 0, @-8
        BLT s43
        MOVB R2, @-6
        MOVB -20(R1), R2
s44:
        CMPQB 0, @-8
        BLT s44
        MOVB R2, @-6
        MOVB -19(R1), R2
s45:
        CMPQB 0, @-8
        BLT s45
        MOVB R2, @-6
        MOVB -18(R1), R2
s46:
        CMPQB 0, @-8
        BLT s46
        MOVB R2, @-6
        MOVB -17(R1), R2
s47:
        CMPQB 0, @-8
        BLT s47
        MOVB R2, @-6
        MOVB -16(R1), R2
s48:
        CMPQB 0, @-8
        BLT s48
        MOVB R2, @-6
        MOVB -15(R1), R2
s49:
        CMPQB 0, @-8
        BLT s49
        MOVB R2, @-6
        MOVB -14(R1), R2
s50:
        CMPQB 0, @-8
        BLT s50
        MOVB R2, @-6
        MOVB -13(R1), R2
s51:
        CMPQB 0, @-8
        BLT s51
        MOVB R2, @-6
        MOVB -12(R1), R2
s52:
        CMPQB 0, @-8
        BLT s52
        MOVB R2, @-6
        MOVB -11(R1), R2
s53:
        CMPQB 0, @-8
        BLT s53
        MOVB R2, @-6
        MOVB -10(R1), R2
s54:
        CMPQB 0, @-8
        BLT s54
        MOVB R2, @-6
        MOVB -9(R1), R2
s55:
        CMPQB 0, @-8
        BLT s55
        MOVB R2, @-6
        MOVB -8(R1), R2
s56:
        CMPQB 0, @-8
        BLT s56
        MOVB R2, @-6
        MOVB -7(R1), R2
s57:
        CMPQB 0, @-8
        BLT s57
        MOVB R2, @-6
        MOVB -6(R1), R2
s58:
        CMPQB 0, @-8
        BLT s58
        MOVB R2, @-6
        MOVB -5(R1), R2
s59:
        CMPQB 0, @-8
        BLT s59
        MOVB R2, @-6
        MOVB -4(R1), R2
s60:
        CMPQB 0, @-8
        BLT s60
        MOVB R2, @-6
        MOVB -3(R1), R2
s61:
        CMPQB 0, @-8
        BLT s61
        MOVB R2, @-6
        MOVB -2(R1), R2
s62:
        CMPQB 0, @-8
        BLT s62
        MOVB R2, @-6
        MOVB -1(R1), R2
s63:
        CMPQB 0, @-8
        BLT s63
        MOVB R2, @-6
        MOVB 0(R1), R2
s64:
        CMPQB 0, @-8
        BLT s64
        MOVB R2, @-6
        MOVB 1(R1), R2
s65:
        CMPQB 0, @-8
        BLT s65
        MOVB R2, @-6
        MOVB 2(R1), R2
s66:
        CMPQB 0, @-8
        BLT s66
        MOVB R2, @-6
        MOVB 3(R1), R2
s67:
        CMPQB 0, @-8
        BLT s67
        MOVB R2, @-6
        MOVB 4(R1), R2
s68:
        CMPQB 0, @-8
        BLT s68
        MOVB R2, @-6
        MOVB 5(R1), R2
s69:
        CMPQB 0, @-8
        BLT s69
        MOVB R2, @-6
        MOVB 6(R1), R2
s70:
        CMPQB 0, @-8
        BLT s70
        MOVB R2, @-6
        MOVB 7(R1), R2
s71:
        CMPQB 0, @-8
        BLT s71
        MOVB R2, @-6
        MOVB 8(R1), R2
s72:
        CMPQB 0, @-8
        BLT s72
        MOVB R2, @-6
        MOVB 9(R1), R2
s73:
        CMPQB 0, @-8
        BLT s73
        MOVB R2, @-6
        MOVB 10(R1), R2
s74:
        CMPQB 0, @-8
        BLT s74
        MOVB R2, @-6
        MOVB 11(R1), R2
s75:
        CMPQB 0, @-8
        BLT s75
        MOVB R2, @-6
        MOVB 12(R1), R2
s76:
        CMPQB 0, @-8
        BLT s76
        MOVB R2, @-6
        MOVB 13(R1), R2
s77:
        CMPQB 0, @-8
        BLT s77
        MOVB R2, @-6
        MOVB 14(R1), R2
s78:
        CMPQB 0, @-8
        BLT s78
        MOVB R2, @-6
        MOVB 15(R1), R2
s79:
        CMPQB 0, @-8
        BLT s79
        MOVB R2, @-6
        MOVB 16(R1), R2
s80:
        CMPQB 0, @-8
        BLT s80
        MOVB R2, @-6
        MOVB 17(R1), R2
s81:
        CMPQB 0, @-8
        BLT s81
        MOVB R2, @-6
        MOVB 18(R1), R2
s82:
        CMPQB 0, @-8
        BLT s82
        MOVB R2, @-6
        MOVB 19(R1), R2
s83:
        CMPQB 0, @-8
        BLT s83
        MOVB R2, @-6
        MOVB 20(R1), R2
s84:
        CMPQB 0, @-8
        BLT s84
        MOVB R2, @-6
        MOVB 21(R1), R2
s85:
        CMPQB 0, @-8
        BLT s85
        MOVB R2, @-6
        MOVB 22(R1), R2
s86:
        CMPQB 0, @-8
        BLT s86
        MOVB R2, @-6
        MOVB 23(R1), R2
s87:
        CMPQB 0, @-8
        BLT s87
        MOVB R2, @-6
        MOVB 24(R1), R2
s88:
        CMPQB 0, @-8
        BLT s88
        MOVB R2, @-6
        MOVB 25(R1), R2
s89:
        CMPQB 0, @-8
        BLT s89
        MOVB R2, @-6
        MOVB 26(R1), R2
s90:
        CMPQB 0, @-8
        BLT s90
        MOVB R2, @-6
        MOVB 27(R1), R2
s91:
        CMPQB 0, @-8
        BLT s91
        MOVB R2, @-6
        MOVB 28(R1), R2
s92:
        CMPQB 0, @-8
        BLT s92
        MOVB R2, @-6
        MOVB 29(R1), R2
s93:
        CMPQB 0, @-8
        BLT s93
        MOVB R2, @-6
        MOVB 30(R1), R2
s94:
        CMPQB 0, @-8
        BLT s94
        MOVB R2, @-6
        MOVB 31(R1), R2
s95:
        CMPQB 0, @-8
        BLT s95
        MOVB R2, @-6
        MOVB 32(R1), R2
s96:
        CMPQB 0, @-8
        BLT s96
        MOVB R2, @-6
        MOVB 33(R1), R2
s97:
        CMPQB 0, @-8
        BLT s97
        MOVB R2, @-6
        MOVB 34(R1), R2
s98:
        CMPQB 0, @-8
        BLT s98
        MOVB R2, @-6
        MOVB 35(R1), R2
s99:
        CMPQB 0, @-8
        BLT s99
        MOVB R2, @-6
        MOVB 36(R1), R2
s100:
        CMPQB 0, @-8
        BLT s100
        MOVB R2, @-6
        MOVB 37(R1), R2
s101:
        CMPQB 0, @-8
        BLT s101
        MOVB R2, @-6
        MOVB 38(R1), R2
s102:
        CMPQB 0, @-8
        BLT s102
        MOVB R2, @-6
        MOVB 39(R1), R2
s103:
        CMPQB 0, @-8
        BLT s103
        MOVB R2, @-6
        MOVB 40(R1), R2
s104:
        CMPQB 0, @-8
        BLT s104
        MOVB R2, @-6
        MOVB 41(R1), R2
s105:
        CMPQB 0, @-8
        BLT s105
        MOVB R2, @-6
        MOVB 42(R1), R2
s106:
        CMPQB 0, @-8
        BLT s106
        MOVB R2, @-6
        MOVB 43(R1), R2
s107:
        CMPQB 0, @-8
        BLT s107
        MOVB R2, @-6
        MOVB 44(R1), R2
s108:
        CMPQB 0, @-8
        BLT s108
        MOVB R2, @-6
        MOVB 45(R1), R2
s109:
        CMPQB 0, @-8
        BLT s109
        MOVB R2, @-6
        MOVB 46(R1), R2
s110:
        CMPQB 0, @-8
        BLT s110
        MOVB R2, @-6
        MOVB 47(R1), R2
s111:
        CMPQB 0, @-8
        BLT s111
        MOVB R2, @-6
        MOVB 48(R1), R2
s112:
        CMPQB 0, @-8
        BLT s112
        MOVB R2, @-6
        MOVB 49(R1), R2
s113:
        CMPQB 0, @-8
        BLT s113
        MOVB R2, @-6
        MOVB 50(R1), R2
s114:
        CMPQB 0, @-8
        BLT s114
        MOVB R2, @-6
        MOVB 51(R1), R2
s115:
        CMPQB 0, @-8
        BLT s115
        MOVB R2, @-6
        MOVB 52(R1), R2
s116:
        CMPQB 0, @-8
        BLT s116
        MOVB R2, @-6
        MOVB 53(R1), R2
s117:
        CMPQB 0, @-8
        BLT s117
        MOVB R2, @-6
        MOVB 54(R1), R2
s118:
        CMPQB 0, @-8
        BLT s118
        MOVB R2, @-6
        MOVB 55(R1), R2
s119:
        CMPQB 0, @-8
        BLT s119
        MOVB R2, @-6
        MOVB 56(R1), R2
s120:
        CMPQB 0, @-8
        BLT s120
        MOVB R2, @-6
        MOVB 57(R1), R2
s121:
        CMPQB 0, @-8
        BLT s121
        MOVB R2, @-6
        MOVB 58(R1), R2
s122:
        CMPQB 0, @-8
        BLT s122
        MOVB R2, @-6
        MOVB 59(R1), R2
s123:
        CMPQB 0, @-8
        BLT s123
        MOVB R2, @-6
        MOVB 60(R1), R2
s124:
        CMPQB 0, @-8
        BLT s124
        MOVB R2, @-6
        MOVB 61(R1), R2
s125:
        CMPQB 0, @-8
        BLT s125
        MOVB R2, @-6
        MOVB 62(R1), R2
s126:
        CMPQB 0, @-8
        BLT s126
        MOVB R2, @-6
        MOVB 63(R1), R2
s127:
        CMPQB 0, @-8
        BLT s127
        MOVB R2, @-6
        MOVB -64(R0), R2
s128:
        CMPQB 0, @-8
        BLT s128
        MOVB R2, @-6
        MOVB -63(R0), R2
s129:
        CMPQB 0, @-8
        BLT s129
        MOVB R2, @-6
        MOVB -62(R0), R2
s130:
        CMPQB 0, @-8
        BLT s130
        MOVB R2, @-6
        MOVB -61(R0), R2
s131:
        CMPQB 0, @-8
        BLT s131
        MOVB R2, @-6
        MOVB -60(R0), R2
s132:
        CMPQB 0, @-8
        BLT s132
        MOVB R2, @-6
        MOVB -59(R0), R2
s133:
        CMPQB 0, @-8
        BLT s133
        MOVB R2, @-6
        MOVB -58(R0), R2
s134:
        CMPQB 0, @-8
        BLT s134
        MOVB R2, @-6
        MOVB -57(R0), R2
s135:
        CMPQB 0, @-8
        BLT s135
        MOVB R2, @-6
        MOVB -56(R0), R2
s136:
        CMPQB 0, @-8
        BLT s136
        MOVB R2, @-6
        MOVB -55(R0), R2
s137:
        CMPQB 0, @-8
        BLT s137
        MOVB R2, @-6
        MOVB -54(R0), R2
s138:
        CMPQB 0, @-8
        BLT s138
        MOVB R2, @-6
        MOVB -53(R0), R2
s139:
        CMPQB 0, @-8
        BLT s139
        MOVB R2, @-6
        MOVB -52(R0), R2
s140:
        CMPQB 0, @-8
        BLT s140
        MOVB R2, @-6
        MOVB -51(R0), R2
s141:
        CMPQB 0, @-8
        BLT s141
        MOVB R2, @-6
        MOVB -50(R0), R2
s142:
        CMPQB 0, @-8
        BLT s142
        MOVB R2, @-6
        MOVB -49(R0), R2
s143:
        CMPQB 0, @-8
        BLT s143
        MOVB R2, @-6
        MOVB -48(R0), R2
s144:
        CMPQB 0, @-8
        BLT s144
        MOVB R2, @-6
        MOVB -47(R0), R2
s145:
        CMPQB 0, @-8
        BLT s145
        MOVB R2, @-6
        MOVB -46(R0), R2
s146:
        CMPQB 0, @-8
        BLT s146
        MOVB R2, @-6
        MOVB -45(R0), R2
s147:
        CMPQB 0, @-8
        BLT s147
        MOVB R2, @-6
        MOVB -44(R0), R2
s148:
        CMPQB 0, @-8
        BLT s148
        MOVB R2, @-6
        MOVB -43(R0), R2
s149:
        CMPQB 0, @-8
        BLT s149
        MOVB R2, @-6
        MOVB -42(R0), R2
s150:
        CMPQB 0, @-8
        BLT s150
        MOVB R2, @-6
        MOVB -41(R0), R2
s151:
        CMPQB 0, @-8
        BLT s151
        MOVB R2, @-6
        MOVB -40(R0), R2
s152:
        CMPQB 0, @-8
        BLT s152
        MOVB R2, @-6
        MOVB -39(R0), R2
s153:
        CMPQB 0, @-8
        BLT s153
        MOVB R2, @-6
        MOVB -38(R0), R2
s154:
        CMPQB 0, @-8
        BLT s154
        MOVB R2, @-6
        MOVB -37(R0), R2
s155:
        CMPQB 0, @-8
        BLT s155
        MOVB R2, @-6
        MOVB -36(R0), R2
s156:
        CMPQB 0, @-8
        BLT s156
        MOVB R2, @-6
        MOVB -35(R0), R2
s157:
        CMPQB 0, @-8
        BLT s157
        MOVB R2, @-6
        MOVB -34(R0), R2
s158:
        CMPQB 0, @-8
        BLT s158
        MOVB R2, @-6
        MOVB -33(R0), R2
s159:
        CMPQB 0, @-8
        BLT s159
        MOVB R2, @-6
        MOVB -32(R0), R2
s160:
        CMPQB 0, @-8
        BLT s160
        MOVB R2, @-6
        MOVB -31(R0), R2
s161:
        CMPQB 0, @-8
        BLT s161
        MOVB R2, @-6
        MOVB -30(R0), R2
s162:
        CMPQB 0, @-8
        BLT s162
        MOVB R2, @-6
        MOVB -29(R0), R2
s163:
        CMPQB 0, @-8
        BLT s163
        MOVB R2, @-6
        MOVB -28(R0), R2
s164:
        CMPQB 0, @-8
        BLT s164
        MOVB R2, @-6
        MOVB -27(R0), R2
s165:
        CMPQB 0, @-8
        BLT s165
        MOVB R2, @-6
        MOVB -26(R0), R2
s166:
        CMPQB 0, @-8
        BLT s166
        MOVB R2, @-6
        MOVB -25(R0), R2
s167:
        CMPQB 0, @-8
        BLT s167
        MOVB R2, @-6
        MOVB -24(R0), R2
s168:
        CMPQB 0, @-8
        BLT s168
        MOVB R2, @-6
        MOVB -23(R0), R2
s169:
        CMPQB 0, @-8
        BLT s169
        MOVB R2, @-6
        MOVB -22(R0), R2
s170:
        CMPQB 0, @-8
        BLT s170
        MOVB R2, @-6
        MOVB -21(R0), R2
s171:
        CMPQB 0, @-8
        BLT s171
        MOVB R2, @-6
        MOVB -20(R0), R2
s172:
        CMPQB 0, @-8
        BLT s172
        MOVB R2, @-6
        MOVB -19(R0), R2
s173:
        CMPQB 0, @-8
        BLT s173
        MOVB R2, @-6
        MOVB -18(R0), R2
s174:
        CMPQB 0, @-8
        BLT s174
        MOVB R2, @-6
        MOVB -17(R0), R2
s175:
        CMPQB 0, @-8
        BLT s175
        MOVB R2, @-6
        MOVB -16(R0), R2
s176:
        CMPQB 0, @-8
        BLT s176
        MOVB R2, @-6
        MOVB -15(R0), R2
s177:
        CMPQB 0, @-8
        BLT s177
        MOVB R2, @-6
        MOVB -14(R0), R2
s178:
        CMPQB 0, @-8
        BLT s178
        MOVB R2, @-6
        MOVB -13(R0), R2
s179:
        CMPQB 0, @-8
        BLT s179
        MOVB R2, @-6
        MOVB -12(R0), R2
s180:
        CMPQB 0, @-8
        BLT s180
        MOVB R2, @-6
        MOVB -11(R0), R2
s181:
        CMPQB 0, @-8
        BLT s181
        MOVB R2, @-6
        MOVB -10(R0), R2
s182:
        CMPQB 0, @-8
        BLT s182
        MOVB R2, @-6
        MOVB -9(R0), R2
s183:
        CMPQB 0, @-8
        BLT s183
        MOVB R2, @-6
        MOVB -8(R0), R2
s184:
        CMPQB 0, @-8
        BLT s184
        MOVB R2, @-6
        MOVB -7(R0), R2
s185:
        CMPQB 0, @-8
        BLT s185
        MOVB R2, @-6
        MOVB -6(R0), R2
s186:
        CMPQB 0, @-8
        BLT s186
        MOVB R2, @-6
        MOVB -5(R0), R2
s187:
        CMPQB 0, @-8
        BLT s187
        MOVB R2, @-6
        MOVB -4(R0), R2
s188:
        CMPQB 0, @-8
        BLT s188
        MOVB R2, @-6
        MOVB -3(R0), R2
s189:
        CMPQB 0, @-8
        BLT s189
        MOVB R2, @-6
        MOVB -2(R0), R2
s190:
        CMPQB 0, @-8
        BLT s190
        MOVB R2, @-6
        MOVB -1(R0), R2
s191:
        CMPQB 0, @-8
        BLT s191
        MOVB R2, @-6
        MOVB 0(R0), R2
s192:
        CMPQB 0, @-8
        BLT s192
        MOVB R2, @-6
        MOVB 1(R0), R2
s193:
        CMPQB 0, @-8
        BLT s193
        MOVB R2, @-6
        MOVB 2(R0), R2
s194:
        CMPQB 0, @-8
        BLT s194
        MOVB R2, @-6
        MOVB 3(R0), R2
s195:
        CMPQB 0, @-8
        BLT s195
        MOVB R2, @-6
        MOVB 4(R0), R2
s196:
        CMPQB 0, @-8
        BLT s196
        MOVB R2, @-6
        MOVB 5(R0), R2
s197:
        CMPQB 0, @-8
        BLT s197
        MOVB R2, @-6
        MOVB 6(R0), R2
s198:
        CMPQB 0, @-8
        BLT s198
        MOVB R2, @-6
        MOVB 7(R0), R2
s199:
        CMPQB 0, @-8
        BLT s199
        MOVB R2, @-6
        MOVB 8(R0), R2
s200:
        CMPQB 0, @-8
        BLT s200
        MOVB R2, @-6
        MOVB 9(R0), R2
s201:
        CMPQB 0, @-8
        BLT s201
        MOVB R2, @-6
        MOVB 10(R0), R2
s202:
        CMPQB 0, @-8
        BLT s202
        MOVB R2, @-6
        MOVB 11(R0), R2
s203:
        CMPQB 0, @-8
        BLT s203
        MOVB R2, @-6
        MOVB 12(R0), R2
s204:
        CMPQB 0, @-8
        BLT s204
        MOVB R2, @-6
        MOVB 13(R0), R2
s205:
        CMPQB 0, @-8
        BLT s205
        MOVB R2, @-6
        MOVB 14(R0), R2
s206:
        CMPQB 0, @-8
        BLT s206
        MOVB R2, @-6
        MOVB 15(R0), R2
s207:
        CMPQB 0, @-8
        BLT s207
        MOVB R2, @-6
        MOVB 16(R0), R2
s208:
        CMPQB 0, @-8
        BLT s208
        MOVB R2, @-6
        MOVB 17(R0), R2
s209:
        CMPQB 0, @-8
        BLT s209
        MOVB R2, @-6
        MOVB 18(R0), R2
s210:
        CMPQB 0, @-8
        BLT s210
        MOVB R2, @-6
        MOVB 19(R0), R2
s211:
        CMPQB 0, @-8
        BLT s211
        MOVB R2, @-6
        MOVB 20(R0), R2
s212:
        CMPQB 0, @-8
        BLT s212
        MOVB R2, @-6
        MOVB 21(R0), R2
s213:
        CMPQB 0, @-8
        BLT s213
        MOVB R2, @-6
        MOVB 22(R0), R2
s214:
        CMPQB 0, @-8
        BLT s214
        MOVB R2, @-6
        MOVB 23(R0), R2
s215:
        CMPQB 0, @-8
        BLT s215
        MOVB R2, @-6
        MOVB 24(R0), R2
s216:
        CMPQB 0, @-8
        BLT s216
        MOVB R2, @-6
        MOVB 25(R0), R2
s217:
        CMPQB 0, @-8
        BLT s217
        MOVB R2, @-6
        MOVB 26(R0), R2
s218:
        CMPQB 0, @-8
        BLT s218
        MOVB R2, @-6
        MOVB 27(R0), R2
s219:
        CMPQB 0, @-8
        BLT s219
        MOVB R2, @-6
        MOVB 28(R0), R2
s220:
        CMPQB 0, @-8
        BLT s220
        MOVB R2, @-6
        MOVB 29(R0), R2
s221:
        CMPQB 0, @-8
        BLT s221
        MOVB R2, @-6
        MOVB 30(R0), R2
s222:
        CMPQB 0, @-8
        BLT s222
        MOVB R2, @-6
        MOVB 31(R0), R2
s223:
        CMPQB 0, @-8
        BLT s223
        MOVB R2, @-6
        MOVB 32(R0), R2
s224:
        CMPQB 0, @-8
        BLT s224
        MOVB R2, @-6
        MOVB 33(R0), R2
s225:
        CMPQB 0, @-8
        BLT s225
        MOVB R2, @-6
        MOVB 34(R0), R2
s226:
        CMPQB 0, @-8
        BLT s226
        MOVB R2, @-6
        MOVB 35(R0), R2
s227:
        CMPQB 0, @-8
        BLT s227
        MOVB R2, @-6
        MOVB 36(R0), R2
s228:
        CMPQB 0, @-8
        BLT s228
        MOVB R2, @-6
        MOVB 37(R0), R2
s229:
        CMPQB 0, @-8
        BLT s229
        MOVB R2, @-6
        MOVB 38(R0), R2
s230:
        CMPQB 0, @-8
        BLT s230
        MOVB R2, @-6
        MOVB 39(R0), R2
s231:
        CMPQB 0, @-8
        BLT s231
        MOVB R2, @-6
        MOVB 40(R0), R2
s232:
        CMPQB 0, @-8
        BLT s232
        MOVB R2, @-6
        MOVB 41(R0), R2
s233:
        CMPQB 0, @-8
        BLT s233
        MOVB R2, @-6
        MOVB 42(R0), R2
s234:
        CMPQB 0, @-8
        BLT s234
        MOVB R2, @-6
        MOVB 43(R0), R2
s235:
        CMPQB 0, @-8
        BLT s235
        MOVB R2, @-6
        MOVB 44(R0), R2
s236:
        CMPQB 0, @-8
        BLT s236
        MOVB R2, @-6
        MOVB 45(R0), R2
s237:
        CMPQB 0, @-8
        BLT s237
        MOVB R2, @-6
        MOVB 46(R0), R2
s238:
        CMPQB 0, @-8
        BLT s238
        MOVB R2, @-6
        MOVB 47(R0), R2
s239:
        CMPQB 0, @-8
        BLT s239
        MOVB R2, @-6
        MOVB 48(R0), R2
s240:
        CMPQB 0, @-8
        BLT s240
        MOVB R2, @-6
        MOVB 49(R0), R2
s241:
        CMPQB 0, @-8
        BLT s241
        MOVB R2, @-6
        MOVB 50(R0), R2
s242:
        CMPQB 0, @-8
        BLT s242
        MOVB R2, @-6
        MOVB 51(R0), R2
s243:
        CMPQB 0, @-8
        BLT s243
        MOVB R2, @-6
        MOVB 52(R0), R2
s244:
        CMPQB 0, @-8
        BLT s244
        MOVB R2, @-6
        MOVB 53(R0), R2
s245:
        CMPQB 0, @-8
        BLT s245
        MOVB R2, @-6
        MOVB 54(R0), R2
s246:
        CMPQB 0, @-8
        BLT s246
        MOVB R2, @-6
        MOVB 55(R0), R2
s247:
        CMPQB 0, @-8
        BLT s247
        MOVB R2, @-6
        MOVB 56(R0), R2
s248:
        CMPQB 0, @-8
        BLT s248
        MOVB R2, @-6
        MOVB 57(R0), R2
s249:
        CMPQB 0, @-8
        BLT s249
        MOVB R2, @-6
        MOVB 58(R0), R2
s250:
        CMPQB 0, @-8
        BLT s250
        MOVB R2, @-6
        MOVB 59(R0), R2
s251:
        CMPQB 0, @-8
        BLT s251
        MOVB R2, @-6
        MOVB 60(R0), R2
s252:
        CMPQB 0, @-8
        BLT s252
        MOVB R2, @-6
        MOVB 61(R0), R2
s253:
        CMPQB 0, @-8
        BLT s253
        MOVB R2, @-6
        MOVB 62(R0), R2
s254:
        CMPQB 0, @-8
        BLT s254
        MOVB R2, @-6
        MOVB 63(R0), R2
s255:
        CMPQB 0, @-8
        BLT s255
        MOVB R2, @-6
        MOVD TOS, R3
        MOVD TOS, R2
        JUMP @H'F00520

load1:  CMPQB 1, R0
        BEQ l1go
        CMPQB 0, R0
        BEQ l0go
        JUMP @H'F0056D
l0go:   MOVD @H'30, R1
        ADDR l0nmi, @H'38
        SPRD SP, R0
l0sync: CMPQB 0, @-4
        BLE l0sync
        CMPQB 0, @-2
        BR l0wait
l0nmi:  MOVB 0(R1), @-6
        ADDQD 1, R1
        ADJSPB -8
l0wait: CMPQB 0, @-4
        BGT l0end
        CMPQB 0, @-16
        BLE l0wait
l0end:  ADDR @H'F0057C, @H'38
        BR lend
l1go:   MOVD @H'30, R1
        ADDR l1nmi, @H'38
        SPRD SP, R0
l1sync: CMPQB 0, @-4
        BLE l1sync
        CMPQB 0, @-2
        BR l1wait
l1nmi:  MOVB @-6, 0(R1)
        ADDQD 1, R1
        ADJSPB -8
l1wait: CMPQB 0, @-4
        BGT l1end
        CMPQB 0, @-16
        BLE l1wait
l1end:  ADDR @H'F00586, @H'38
lend:   MOVD R1, @H'30
        LPRW MOD, H'20
        LPRD SB, @H'20
        LPRD SP, R0
        JUMP @H'F00575
