module sbox_SKINNY128_INV(
    input  wire x0,
    input  wire x1,
    input  wire x2,
    input  wire x3,
    input  wire x4,
    input  wire x5,
    input  wire x6,
    input  wire x7,
    output wire f0,
    output wire f1,
    output wire f2,
    output wire f3,
    output wire f4,
    output wire f5,
    output wire f6,
    output wire f7
);

    wire T_0,   T_1,   T_2,   T_3,   T_4,   T_5,   T_6,   T_7,   T_8,   T_9;
    wire T_10,  T_11,  T_12,  T_13,  T_14,  T_15,  T_16,  T_17,  T_18,  T_19;
    wire T_20,  T_21,  T_22,  T_23,  T_24,  T_25,  T_26,  T_27,  T_28,  T_29;
    wire T_30,  T_31,  T_32,  T_33,  T_34,  T_35,  T_36,  T_37,  T_38,  T_39;
    wire T_40,  T_41,  T_42,  T_43,  T_44,  T_45,  T_46,  T_47,  T_48,  T_49;
    wire T_50,  T_51,  T_52,  T_53,  T_54,  T_55,  T_56,  T_57,  T_58,  T_59;
    wire T_60,  T_61,  T_62,  T_63,  T_64,  T_65,  T_66,  T_67,  T_68,  T_69;
    wire T_70,  T_71,  T_72,  T_73,  T_74,  T_75,  T_76,  T_77,  T_78,  T_79;
    wire T_80,  T_81,  T_82,  T_83,  T_84,  T_85,  T_86,  T_87,  T_88,  T_89;
    wire T_90,  T_91,  T_92,  T_93,  T_94,  T_95,  T_96,  T_97,  T_98,  T_99;
    wire T_100, T_101, T_102, T_103, T_104, T_105, T_106, T_107, T_108, T_109;
    wire T_110, T_111, T_112, T_113, T_114, T_115, T_116, T_117, T_118, T_119;
    wire T_120, T_121, T_122, T_123, T_124, T_125, T_126, T_127, T_128, T_129;
    wire T_130, T_131, T_132, T_133, T_134, T_135, T_136, T_137, T_138, T_139;
    wire T_140, T_141, T_142, T_143, T_144, T_145, T_146, T_147, T_148, T_149;
    wire T_150, T_151, T_152, T_153, T_154, T_155, T_156, T_157, T_158, T_159;
    wire T_160, T_161, T_162, T_163, T_164;

    INV_X1   U0   (.A(x2),                 .ZN(T_0));
    INV_X1   U1   (.A(x6),                 .ZN(T_1));
    AND2_X1  U2   (.A1(x3),    .A2(x4),    .ZN(T_2));
    AND2_X1  U3   (.A1(x0),    .A2(T_0),   .ZN(T_3));
    AND2_X1  U4   (.A1(T_2),   .A2(T_3),   .ZN(T_4));
    AND2_X1  U5   (.A1(T_4),   .A2(T_1),   .ZN(T_5));
    INV_X1   U6   (.A(x0),                 .ZN(T_6));
    INV_X1   U7   (.A(x5),                 .ZN(T_7));
    AND2_X1  U8   (.A1(x6),    .A2(T_6),   .ZN(T_8));
    AND2_X1  U9   (.A1(x1),    .A2(T_0),   .ZN(T_9));
    AND2_X1  U10  (.A1(T_8),   .A2(T_9),   .ZN(T_10));
    AND2_X1  U11  (.A1(T_10),  .A2(T_7),   .ZN(T_11));
    AND2_X1  U12  (.A1(x6),    .A2(T_6),   .ZN(T_12));
    AND2_X1  U13  (.A1(x3),    .A2(T_0),   .ZN(T_13));
    AND2_X1  U14  (.A1(T_12),  .A2(T_13),  .ZN(T_14));
    AND2_X1  U15  (.A1(T_14),  .A2(T_7),   .ZN(T_15));
    AND2_X1  U16  (.A1(x5),    .A2(x6),    .ZN(T_16));
    AND2_X1  U17  (.A1(x4),    .A2(T_6),   .ZN(T_17));
    AND2_X1  U18  (.A1(T_16),  .A2(T_17),  .ZN(T_18));
    NAND2_X1 U19  (.A1(x1),    .A2(x4),    .ZN(T_19));
    AND2_X1  U20  (.A1(x0),    .A2(x5),    .ZN(T_20));
    AND2_X1  U21  (.A1(T_20),  .A2(T_19),  .ZN(T_21));
    AND2_X1  U22  (.A1(T_21),  .A2(T_1),   .ZN(T_22));
    AND2_X1  U23  (.A1(x4),    .A2(x5),    .ZN(T_23));
    AND2_X1  U24  (.A1(x1),    .A2(T_0),   .ZN(T_24));
    AND2_X1  U25  (.A1(T_23),  .A2(T_24),  .ZN(T_25));
    AND2_X1  U26  (.A1(T_25),  .A2(T_1),   .ZN(T_26));
    NAND2_X1 U27  (.A1(x1),    .A2(x5),    .ZN(T_27));
    AND2_X1  U28  (.A1(x2),    .A2(x4),    .ZN(T_28));
    AND2_X1  U29  (.A1(T_28),  .A2(T_27),  .ZN(T_29));
    AND2_X1  U30  (.A1(x0),    .A2(T_1),   .ZN(T_30));
    AND2_X1  U31  (.A1(T_29),  .A2(T_30),  .ZN(T_31));
    AND2_X1  U32  (.A1(x5),    .A2(T_6),   .ZN(T_32));
    AND2_X1  U33  (.A1(x4),    .A2(T_0),   .ZN(T_33));
    AND2_X1  U34  (.A1(T_32),  .A2(T_33),  .ZN(T_34));
    AND2_X1  U35  (.A1(x3),    .A2(T_1),   .ZN(T_35));
    AND2_X1  U36  (.A1(T_34),  .A2(T_35),  .ZN(T_36));
    INV_X1   U37  (.A(x7),                 .ZN(T_37));
    AND2_X1  U38  (.A1(x0),    .A2(x4),    .ZN(T_38));
    AND2_X1  U39  (.A1(T_38),  .A2(T_37),  .ZN(T_39));
    AND2_X1  U40  (.A1(x5),    .A2(x7),    .ZN(T_40));
    AND2_X1  U41  (.A1(x1),    .A2(T_6),   .ZN(T_41));
    AND2_X1  U42  (.A1(T_40),  .A2(T_41),  .ZN(T_42));
    AND2_X1  U43  (.A1(T_42),  .A2(T_0),   .ZN(T_43));
    AND2_X1  U44  (.A1(x5),    .A2(x7),    .ZN(T_44));
    AND2_X1  U45  (.A1(x3),    .A2(T_0),   .ZN(T_45));
    AND2_X1  U46  (.A1(T_44),  .A2(T_45),  .ZN(T_46));
    AND2_X1  U47  (.A1(x3),    .A2(x7),    .ZN(T_47));
    AND2_X1  U48  (.A1(x0),    .A2(T_0),   .ZN(T_48));
    AND2_X1  U49  (.A1(T_47),  .A2(T_48),  .ZN(T_49));
    AND2_X1  U50  (.A1(T_49),  .A2(T_7),   .ZN(T_50));
    INV_X1   U51  (.A(x4),                 .ZN(T_51));
    AND2_X1  U52  (.A1(x7),    .A2(T_6),   .ZN(T_52));
    AND2_X1  U53  (.A1(x5),    .A2(T_51),  .ZN(T_53));
    AND2_X1  U54  (.A1(T_52),  .A2(T_53),  .ZN(T_54));
    INV_X1   U55  (.A(x1),                 .ZN(T_55));
    AND2_X1  U56  (.A1(x7),    .A2(T_6),   .ZN(T_56));
    AND2_X1  U57  (.A1(x6),    .A2(T_55),  .ZN(T_57));
    AND2_X1  U58  (.A1(T_56),  .A2(T_57),  .ZN(T_58));
    NAND2_X1 U59  (.A1(x2),    .A2(x7),    .ZN(T_59));
    AND2_X1  U60  (.A1(x0),    .A2(T_1),   .ZN(T_60));
    AND2_X1  U61  (.A1(T_59),  .A2(T_60),  .ZN(T_61));
    AND2_X1  U62  (.A1(x2),    .A2(x6),    .ZN(T_62));
    NAND2_X1 U63  (.A1(T_62),  .A2(x7),    .ZN(T_63));
    AND2_X1  U64  (.A1(x1),    .A2(T_63),  .ZN(T_64));
    AND2_X1  U65  (.A1(x6),    .A2(x7),    .ZN(T_65));
    AND2_X1  U66  (.A1(x3),    .A2(T_0),   .ZN(T_66));
    AND2_X1  U67  (.A1(T_65),  .A2(T_66),  .ZN(T_67));
    AND2_X1  U68  (.A1(x4),    .A2(x6),    .ZN(T_68));
    AND2_X1  U69  (.A1(T_68),  .A2(T_37),  .ZN(T_69));
    AND2_X1  U70  (.A1(x0),    .A2(x1),    .ZN(T_70));
    AND2_X1  U71  (.A1(x6),    .A2(x7),    .ZN(T_71));
    AND2_X1  U72  (.A1(x2),    .A2(T_71),  .ZN(T_72));
    AND2_X1  U73  (.A1(T_70),  .A2(T_72),  .ZN(T_73));
    XOR2_X1  U74  (.A(T_5),    .B(T_11),   .Z(T_74));
    XOR2_X1  U75  (.A(T_15),   .B(T_18),   .Z(T_75));
    XOR2_X1  U76  (.A(T_22),   .B(T_26),   .Z(T_76));
    XOR2_X1  U77  (.A(T_31),   .B(T_36),   .Z(T_77));
    XOR2_X1  U78  (.A(T_39),   .B(T_43),   .Z(T_78));
    XOR2_X1  U79  (.A(T_46),   .B(T_50),   .Z(T_79));
    XOR2_X1  U80  (.A(T_54),   .B(T_58),   .Z(T_80));
    XOR2_X1  U81  (.A(T_61),   .B(T_64),   .Z(T_81));
    XOR2_X1  U82  (.A(T_67),   .B(T_69),   .Z(T_82));
    XOR2_X1  U83  (.A(T_74),   .B(T_75),   .Z(T_83));
    XOR2_X1  U84  (.A(T_76),   .B(T_77),   .Z(T_84));
    XOR2_X1  U85  (.A(T_78),   .B(T_79),   .Z(T_85));
    XOR2_X1  U86  (.A(T_80),   .B(T_81),   .Z(T_86));
    XOR2_X1  U87  (.A(T_82),   .B(T_73),   .Z(T_87));
    XOR2_X1  U88  (.A(T_83),   .B(T_84),   .Z(T_88));
    XOR2_X1  U89  (.A(T_85),   .B(T_86),   .Z(T_89));
    XOR2_X1  U90  (.A(T_88),   .B(T_89),   .Z(T_90));
    XOR2_X1  U91  (.A(T_90),   .B(T_87),   .Z(T_91));

    INV_X1   U92  (.A(x0),                 .ZN(T_92));
    INV_X1   U93  (.A(x1),                 .ZN(T_93));
    INV_X1   U94  (.A(x2),                 .ZN(T_94));
    INV_X1   U95  (.A(x4),                 .ZN(T_95));
    INV_X1   U96  (.A(x6),                 .ZN(T_96));
    AND2_X1  U97  (.A1(T_93),  .A2(T_94),  .ZN(T_97));
    AND2_X1  U98  (.A1(T_92),  .A2(T_95),  .ZN(T_98));
    AND2_X1  U99  (.A1(T_97),  .A2(T_98),  .ZN(T_99));
    AND2_X1  U100 (.A1(T_99),  .A2(T_96),  .ZN(T_100));
    AND2_X1  U101 (.A1(x3),    .A2(T_95),  .ZN(T_101));
    AND2_X1  U102 (.A1(T_101), .A2(T_96),  .ZN(T_102));
    INV_X1   U103 (.A(x3),                 .ZN(T_103));
    AND2_X1  U104 (.A1(T_103), .A2(T_95),  .ZN(T_104));
    AND2_X1  U105 (.A1(x2),    .A2(T_96),  .ZN(T_105));
    AND2_X1  U106 (.A1(T_104), .A2(T_105), .ZN(T_106));
    INV_X1   U107 (.A(x7),                 .ZN(T_107));
    AND2_X1  U108 (.A1(T_93),  .A2(T_94),  .ZN(T_108));
    AND2_X1  U109 (.A1(T_92),  .A2(T_107), .ZN(T_109));
    AND2_X1  U110 (.A1(T_108), .A2(T_109), .ZN(T_110));
    AND2_X1  U111 (.A1(x3),    .A2(T_107), .ZN(T_111));
    AND2_X1  U112 (.A1(x2),    .A2(T_103), .ZN(T_112));
    AND2_X1  U113 (.A1(T_112), .A2(T_107), .ZN(T_113));
    AND2_X1  U114 (.A1(x4),    .A2(T_107), .ZN(T_114));
    XOR2_X1  U115 (.A(T_100),  .B(T_102),  .Z(T_115));
    XOR2_X1  U116 (.A(T_106),  .B(T_110),  .Z(T_116));
    XOR2_X1  U117 (.A(T_111),  .B(T_113),  .Z(T_117));
    XOR2_X1  U118 (.A(T_114),  .B(x5),     .Z(T_118));
    XOR2_X1  U119 (.A(T_115),  .B(T_116),  .Z(T_119));
    XOR2_X1  U120 (.A(T_117),  .B(T_118),  .Z(T_120));
    XOR2_X1  U121 (.A(T_119),  .B(T_120),  .Z(T_121));

    INV_X1   U122 (.A(x0),                 .ZN(T_122));
    INV_X1   U123 (.A(x1),                 .ZN(T_123));
    INV_X1   U124 (.A(x4),                 .ZN(T_124));
    INV_X1   U125 (.A(x6),                 .ZN(T_125));
    AND2_X1  U126 (.A1(T_123), .A2(T_124), .ZN(T_126));
    AND2_X1  U127 (.A1(T_122), .A2(T_125), .ZN(T_127));
    AND2_X1  U128 (.A1(T_126), .A2(T_127), .ZN(T_128));
    INV_X1   U129 (.A(x3),                 .ZN(T_129));
    AND2_X1  U130 (.A1(T_129), .A2(T_124), .ZN(T_130));
    AND2_X1  U131 (.A1(T_130), .A2(T_125), .ZN(T_131));
    INV_X1   U132 (.A(x7),                 .ZN(T_132));
    AND2_X1  U133 (.A1(T_122), .A2(T_123), .ZN(T_133));
    AND2_X1  U134 (.A1(T_133), .A2(T_132), .ZN(T_134));
    AND2_X1  U135 (.A1(T_129), .A2(T_132), .ZN(T_135));
    XOR2_X1  U136 (.A(T_128),  .B(T_131),  .Z(T_136));
    XOR2_X1  U137 (.A(T_134),  .B(T_135),  .Z(T_137));
    XOR2_X1  U138 (.A(T_136),  .B(T_137),  .Z(T_138));
    XOR2_X1  U139 (.A(T_138),  .B(x2),     .Z(T_139));

    INV_X1   U140 (.A(x0),                 .ZN(T_140));
    INV_X1   U141 (.A(x1),                 .ZN(T_141));
    INV_X1   U142 (.A(x2),                 .ZN(T_142));
    AND2_X1  U143 (.A1(T_140), .A2(T_141), .ZN(T_143));
    AND2_X1  U144 (.A1(T_143), .A2(T_142), .ZN(T_144));
    INV_X1   U145 (.A(x3),                 .ZN(T_145));
    AND2_X1  U146 (.A1(T_142), .A2(T_145), .ZN(T_146));
    XOR2_X1  U147 (.A(T_144),  .B(T_146),  .Z(T_147));
    XOR2_X1  U148 (.A(T_147),  .B(x4),     .Z(T_148));

    INV_X1   U149 (.A(x0),                 .ZN(T_149));
    INV_X1   U150 (.A(x5),                 .ZN(T_150));
    AND2_X1  U151 (.A1(T_149), .A2(T_150), .ZN(T_151));
    XOR2_X1  U152 (.A(T_151),  .B(x6),     .Z(T_152));

    INV_X1   U153 (.A(x1),                 .ZN(T_153));
    INV_X1   U154 (.A(x2),                 .ZN(T_154));
    AND2_X1  U155 (.A1(T_153), .A2(T_154), .ZN(T_155));
    XOR2_X1  U156 (.A(T_155),  .B(x0),     .Z(T_156));

    INV_X1   U157 (.A(x0),                 .ZN(T_157));
    INV_X1   U158 (.A(x1),                 .ZN(T_158));
    AND2_X1  U159 (.A1(T_157), .A2(T_158), .ZN(T_159));
    XOR2_X1  U160 (.A(T_159),  .B(x3),     .Z(T_160));

    INV_X1   U161 (.A(x4),                 .ZN(T_161));
    INV_X1   U162 (.A(x6),                 .ZN(T_162));
    AND2_X1  U163 (.A1(T_161), .A2(T_162), .ZN(T_163));
    XOR2_X1  U164 (.A(T_163),  .B(x7),     .Z(T_164));

    assign f0 = T_152;
    assign f1 = T_121;
    assign f2 = T_156;
    assign f3 = T_91;
    assign f4 = T_160;
    assign f5 = T_164;
    assign f6 = T_148;
    assign f7 = T_139;

endmodule