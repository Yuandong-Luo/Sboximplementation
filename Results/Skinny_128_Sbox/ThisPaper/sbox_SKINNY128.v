module sbox_SKINNY128(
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
    wire T_100, T_101, T_102, T_103, T_104;

    NOR2_X1  U0   (.A1(x5),    .A2(x4),    .ZN(T_0));
    NOR2_X1  U1   (.A1(x1),    .A2(x0),    .ZN(T_1));
    NOR2_X1  U2   (.A1(T_1),   .A2(x3),    .ZN(T_2));
    NAND2_X1 U3   (.A1(T_0),   .A2(x7),    .ZN(T_3));
    NAND2_X1 U4   (.A1(T_3),   .A2(T_0),   .ZN(T_4));
    NAND2_X1 U5   (.A1(T_3),   .A2(x7),    .ZN(T_5));
    NAND2_X1 U6   (.A1(T_5),   .A2(T_4),   .ZN(T_6));
    INV_X1   U7   (.A(T_2),                .ZN(T_7));
    NAND2_X1 U8   (.A1(T_1),   .A2(x3),    .ZN(T_8));
    NAND2_X1 U9   (.A1(T_8),   .A2(T_7),   .ZN(T_9));
    INV_X1   U10  (.A(T_9),                .ZN(T_10));
    INV_X1   U11  (.A(T_6),                .ZN(T_11));
    NOR2_X1  U12  (.A1(T_6),   .A2(x2),    .ZN(T_12));
    NAND2_X1 U13  (.A1(T_12),  .A2(T_9),   .ZN(T_13));
    NAND2_X1 U14  (.A1(T_11),  .A2(T_9),   .ZN(T_14));
    NAND2_X1 U15  (.A1(T_14),  .A2(x2),    .ZN(T_15));
    NAND2_X1 U16  (.A1(T_15),  .A2(T_13),  .ZN(T_16));
    NOR2_X1  U17  (.A1(x7),    .A2(x2),    .ZN(T_17));
    NAND2_X1 U18  (.A1(x7),    .A2(x2),    .ZN(T_18));
    INV_X1   U19  (.A(T_17),               .ZN(T_19));
    NAND2_X1 U20  (.A1(T_19),  .A2(T_18),  .ZN(T_20));
    NOR2_X1  U21  (.A1(T_9),   .A2(x4),    .ZN(T_21));
    NOR2_X1  U22  (.A1(T_0),   .A2(x4),    .ZN(T_22));
    NOR2_X1  U23  (.A1(T_22),  .A2(T_20),  .ZN(T_23));
    NAND2_X1 U24  (.A1(T_23),  .A2(T_9),   .ZN(T_24));
    NAND2_X1 U25  (.A1(T_22),  .A2(T_20),  .ZN(T_25));
    NAND2_X1 U26  (.A1(T_25),  .A2(T_24),  .ZN(T_26));
    NOR2_X1  U27  (.A1(T_26),  .A2(T_21),  .ZN(T_27));
    NOR2_X1  U28  (.A1(T_6),   .A2(x4),    .ZN(T_28));
    NAND2_X1 U29  (.A1(T_28),  .A2(x6),    .ZN(T_29));
    NAND2_X1 U30  (.A1(T_29),  .A2(T_28),  .ZN(T_30));
    NAND2_X1 U31  (.A1(T_29),  .A2(x6),    .ZN(T_31));
    NAND2_X1 U32  (.A1(T_31),  .A2(T_30),  .ZN(T_32));
    NOR2_X1  U33  (.A1(x6),    .A2(x5),    .ZN(T_33));
    NOR2_X1  U34  (.A1(T_33),  .A2(x1),    .ZN(T_34));
    NAND2_X1 U35  (.A1(T_33),  .A2(x1),    .ZN(T_35));
    INV_X1   U36  (.A(T_35),               .ZN(T_36));
    NOR2_X1  U37  (.A1(T_36),  .A2(T_34),  .ZN(T_37));
    INV_X1   U38  (.A(T_37),               .ZN(T_38));
    NAND2_X1 U39  (.A1(T_38),  .A2(T_14),  .ZN(T_39));
    NAND2_X1 U40  (.A1(T_37),  .A2(x0),    .ZN(T_40));
    NAND2_X1 U41  (.A1(x2),    .A2(x0),    .ZN(T_41));
    NAND2_X1 U42  (.A1(T_41),  .A2(x2),    .ZN(T_42));
    NAND2_X1 U43  (.A1(T_41),  .A2(x0),    .ZN(T_43));
    NAND2_X1 U44  (.A1(T_43),  .A2(T_42),  .ZN(T_44));
    NAND2_X1 U45  (.A1(T_44),  .A2(T_38),  .ZN(T_45));
    NAND2_X1 U46  (.A1(T_45),  .A2(T_40),  .ZN(T_46));
    NAND2_X1 U47  (.A1(T_46),  .A2(T_39),  .ZN(T_47));
    NOR2_X1  U48  (.A1(T_44),  .A2(T_37),  .ZN(T_48));
    NAND2_X1 U49  (.A1(T_48),  .A2(T_14),  .ZN(T_49));
    NAND2_X1 U50  (.A1(T_49),  .A2(T_47),  .ZN(T_50));
    NOR2_X1  U51  (.A1(x4),    .A2(x7),    .ZN(T_51));
    NAND2_X1 U52  (.A1(x4),    .A2(x7),    .ZN(T_52));
    INV_X1   U53  (.A(T_51),               .ZN(T_53));
    NAND2_X1 U54  (.A1(T_53),  .A2(T_52),  .ZN(T_54));
    INV_X1   U55  (.A(T_54),               .ZN(T_55));
    INV_X1   U56  (.A(x3),                 .ZN(T_56));
    INV_X1   U57  (.A(T_1),                .ZN(T_57));
    NAND2_X1 U58  (.A1(T_57),  .A2(T_56),  .ZN(T_58));
    NAND2_X1 U59  (.A1(T_58),  .A2(T_8),   .ZN(T_59));
    NAND2_X1 U60  (.A1(T_51),  .A2(x6),    .ZN(T_60));
    NAND2_X1 U61  (.A1(T_60),  .A2(T_51),  .ZN(T_61));
    NAND2_X1 U62  (.A1(T_60),  .A2(x6),    .ZN(T_62));
    NAND2_X1 U63  (.A1(T_61),  .A2(T_62),  .ZN(T_63));
    NAND2_X1 U64  (.A1(T_63),  .A2(x5),    .ZN(T_64));
    NAND2_X1 U65  (.A1(x1),    .A2(x0),    .ZN(T_65));
    INV_X1   U66  (.A(x5),                 .ZN(T_66));
    NOR2_X1  U67  (.A1(T_65),  .A2(T_66),  .ZN(T_67));
    NOR2_X1  U68  (.A1(T_44),  .A2(x1),    .ZN(T_68));
    NOR2_X1  U69  (.A1(T_66),  .A2(T_5),   .ZN(T_69));
    NAND2_X1 U70  (.A1(T_68),  .A2(T_69),  .ZN(T_70));
    NAND2_X1 U71  (.A1(x2),    .A2(x3),    .ZN(T_71));
    NAND2_X1 U72  (.A1(T_71),  .A2(x2),    .ZN(T_72));
    NAND2_X1 U73  (.A1(T_71),  .A2(x3),    .ZN(T_73));
    NAND2_X1 U74  (.A1(T_72),  .A2(T_73),  .ZN(T_74));
    NOR2_X1  U75  (.A1(x1),    .A2(x7),    .ZN(T_75));
    NAND2_X1 U76  (.A1(T_75),  .A2(x5),    .ZN(T_76));
    NOR2_X1  U77  (.A1(T_74),  .A2(T_76),  .ZN(T_77));
    NOR2_X1  U78  (.A1(T_77),  .A2(T_67),  .ZN(T_78));
    NAND2_X1 U79  (.A1(T_64),  .A2(T_70),  .ZN(T_79));
    NAND2_X1 U80  (.A1(T_3),   .A2(x6),    .ZN(T_80));
    NAND2_X1 U81  (.A1(T_80),  .A2(T_3),   .ZN(T_81));
    NAND2_X1 U82  (.A1(T_80),  .A2(x6),    .ZN(T_82));
    NAND2_X1 U83  (.A1(T_81),  .A2(T_82),  .ZN(T_83));
    NAND2_X1 U84  (.A1(x6),    .A2(x1),    .ZN(T_84));
    NAND2_X1 U85  (.A1(T_84),  .A2(x6),    .ZN(T_85));
    NAND2_X1 U86  (.A1(T_84),  .A2(x1),    .ZN(T_86));
    NAND2_X1 U87  (.A1(T_85),  .A2(T_86),  .ZN(T_87));
    NAND2_X1 U88  (.A1(T_66),  .A2(T_87),  .ZN(T_88));
    INV_X1   U89  (.A(T_88),               .ZN(T_89));
    NAND2_X1 U90  (.A1(T_89),  .A2(T_83),  .ZN(T_90));
    NOR2_X1  U91  (.A1(x5),    .A2(x0),    .ZN(T_91));
    NAND2_X1 U92  (.A1(T_91),  .A2(T_88),  .ZN(T_92));
    INV_X1   U93  (.A(T_92),               .ZN(T_93));
    NAND2_X1 U94  (.A1(T_93),  .A2(T_83),  .ZN(T_94));
    NAND2_X1 U95  (.A1(T_59),  .A2(T_55),  .ZN(T_95));
    NAND2_X1 U96  (.A1(T_95),  .A2(T_44),  .ZN(T_96));
    NOR2_X1  U97  (.A1(T_96),  .A2(T_90),  .ZN(T_97));
    NOR2_X1  U98  (.A1(T_44),  .A2(T_54),  .ZN(T_98));
    NAND2_X1 U99  (.A1(T_98),  .A2(T_59),  .ZN(T_99));
    NOR2_X1  U100 (.A1(T_99),  .A2(T_90),  .ZN(T_100));
    NAND2_X1 U101 (.A1(T_94),  .A2(T_78),  .ZN(T_101));
    NOR2_X1  U102 (.A1(T_101), .A2(T_79),  .ZN(T_102));
    NOR2_X1  U103 (.A1(T_100), .A2(T_97),  .ZN(T_103));
    NAND2_X1 U104 (.A1(T_103), .A2(T_102), .ZN(T_104));

    assign f0 = T_16;
    assign f1 = T_10;
    assign f2 = T_6;
    assign f3 = T_27;
    assign f4 = T_32;
    assign f5 = T_37;
    assign f6 = T_50;
    assign f7 = T_104;

endmodule