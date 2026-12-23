module sbox_SPEEDY_INV(
    input  wire x0,
    input  wire x1,
    input  wire x2,
    input  wire x3,
    input  wire x4,
    input  wire x5,
    output wire f0,
    output wire f1,
    output wire f2,
    output wire f3,
    output wire f4,
    output wire f5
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
    wire T_110, T_111, T_112, T_113, T_114, T_115, T_116, T_117;

    INV_X1   U0   (.A(x1),                 .ZN(T_0));
    NAND2_X1 U1   (.A1(T_0),   .A2(x4),    .ZN(T_1));
    NOR2_X1  U2   (.A1(x3),    .A2(x2),    .ZN(T_2));
    NOR2_X1  U3   (.A1(x3),    .A2(x1),    .ZN(T_3));
    NAND2_X1 U4   (.A1(T_3),   .A2(x2),    .ZN(T_4));
    NAND2_X1 U5   (.A1(T_4),   .A2(x5),    .ZN(T_5));
    NAND2_X1 U6   (.A1(T_2),   .A2(T_1),   .ZN(T_6));
    NAND2_X1 U7   (.A1(x2),    .A2(x1),    .ZN(T_7));
    NAND2_X1 U8   (.A1(T_7),   .A2(x5),    .ZN(T_8));
    NAND2_X1 U9   (.A1(T_8),   .A2(x4),    .ZN(T_9));
    NAND2_X1 U10  (.A1(T_9),   .A2(x0),    .ZN(T_10));
    NAND2_X1 U11  (.A1(T_6),   .A2(T_5),   .ZN(T_11));
    NAND2_X1 U12  (.A1(x4),    .A2(x2),    .ZN(T_12));
    NAND2_X1 U13  (.A1(T_12),  .A2(x3),    .ZN(T_13));
    NOR2_X1  U14  (.A1(x4),    .A2(x2),    .ZN(T_14));
    NAND2_X1 U15  (.A1(x5),    .A2(x1),    .ZN(T_15));
    NAND2_X1 U16  (.A1(T_15),  .A2(T_14),  .ZN(T_16));
    NAND2_X1 U17  (.A1(x1),    .A2(x0),    .ZN(T_17));
    NOR2_X1  U18  (.A1(x5),    .A2(x1),    .ZN(T_18));
    NAND2_X1 U19  (.A1(x2),    .A2(x0),    .ZN(T_19));
    NAND2_X1 U20  (.A1(T_19),  .A2(T_18),  .ZN(T_20));
    NAND2_X1 U21  (.A1(T_20),  .A2(T_17),  .ZN(T_21));
    NAND2_X1 U22  (.A1(T_21),  .A2(T_13),  .ZN(T_22));
    NAND2_X1 U23  (.A1(T_17),  .A2(x2),    .ZN(T_23));
    NAND2_X1 U24  (.A1(x4),    .A2(x3),    .ZN(T_24));
    NOR2_X1  U25  (.A1(T_24),  .A2(x5),    .ZN(T_25));
    NAND2_X1 U26  (.A1(T_23),  .A2(T_16),  .ZN(T_26));
    NAND2_X1 U27  (.A1(T_11),  .A2(T_10),  .ZN(T_27));
    INV_X1   U28  (.A(T_25),               .ZN(T_28));
    NAND2_X1 U29  (.A1(T_28),  .A2(T_26),  .ZN(T_29));
    NAND2_X1 U30  (.A1(T_29),  .A2(T_22),  .ZN(T_30));
    NAND2_X1 U31  (.A1(T_30),  .A2(T_27),  .ZN(T_31));

    NAND2_X1 U32  (.A1(T_19),  .A2(T_0),   .ZN(T_32));
    INV_X1   U33  (.A(x3),                 .ZN(T_33));
    NAND2_X1 U34  (.A1(T_33),  .A2(T_32),  .ZN(T_34));
    NAND2_X1 U35  (.A1(T_34),  .A2(x5),    .ZN(T_35));
    NAND2_X1 U36  (.A1(x3),    .A2(x2),    .ZN(T_36));
    NAND2_X1 U37  (.A1(T_36),  .A2(x4),    .ZN(T_37));
    NAND2_X1 U38  (.A1(T_37),  .A2(T_0),   .ZN(T_38));
    NAND2_X1 U39  (.A1(T_38),  .A2(T_35),  .ZN(T_39));
    INV_X1   U40  (.A(x0),                 .ZN(T_40));
    NAND2_X1 U41  (.A1(T_40),  .A2(T_12),  .ZN(T_41));
    NAND2_X1 U42  (.A1(x5),    .A2(x2),    .ZN(T_42));
    NOR2_X1  U43  (.A1(T_42),  .A2(x3),    .ZN(T_43));
    NOR2_X1  U44  (.A1(T_43),  .A2(T_41),  .ZN(T_44));
    NAND2_X1 U45  (.A1(T_44),  .A2(T_1),   .ZN(T_45));
    NAND2_X1 U46  (.A1(T_45),  .A2(T_39),  .ZN(T_46));
    NOR2_X1  U47  (.A1(x5),    .A2(x0),    .ZN(T_47));
    NAND2_X1 U48  (.A1(T_47),  .A2(T_37),  .ZN(T_48));
    NOR2_X1  U49  (.A1(T_2),   .A2(x0),    .ZN(T_49));
    NAND2_X1 U50  (.A1(T_49),  .A2(T_14),  .ZN(T_50));
    NOR2_X1  U51  (.A1(x2),    .A2(x1),    .ZN(T_51));
    NAND2_X1 U52  (.A1(x5),    .A2(x0),    .ZN(T_52));
    NAND2_X1 U53  (.A1(T_37),  .A2(T_7),   .ZN(T_53));
    NAND2_X1 U54  (.A1(T_52),  .A2(T_33),  .ZN(T_54));
    NAND2_X1 U55  (.A1(T_54),  .A2(T_17),  .ZN(T_55));
    NAND2_X1 U56  (.A1(T_55),  .A2(T_53),  .ZN(T_56));
    NAND2_X1 U57  (.A1(T_56),  .A2(T_50),  .ZN(T_57));
    NOR2_X1  U58  (.A1(T_51),  .A2(T_47),  .ZN(T_58));
    NAND2_X1 U59  (.A1(T_52),  .A2(T_7),   .ZN(T_59));
    NAND2_X1 U60  (.A1(T_59),  .A2(T_13),  .ZN(T_60));
    NAND2_X1 U61  (.A1(T_60),  .A2(T_58),  .ZN(T_61));
    NAND2_X1 U62  (.A1(T_61),  .A2(T_48),  .ZN(T_62));
    NAND2_X1 U63  (.A1(T_62),  .A2(T_57),  .ZN(T_63));
    NAND2_X1 U64  (.A1(T_63),  .A2(T_46),  .ZN(T_64));

    NOR2_X1  U65  (.A1(T_52),  .A2(T_24),  .ZN(T_65));
    NAND2_X1 U66  (.A1(T_42),  .A2(T_1),   .ZN(T_66));
    NOR2_X1  U67  (.A1(T_25),  .A2(x5),    .ZN(T_67));
    NAND2_X1 U68  (.A1(T_66),  .A2(T_12),  .ZN(T_68));
    NAND2_X1 U69  (.A1(T_67),  .A2(T_19),  .ZN(T_69));
    NOR2_X1  U70  (.A1(T_66),  .A2(T_65),  .ZN(T_70));
    NAND2_X1 U71  (.A1(T_34),  .A2(T_10),  .ZN(T_71));
    NAND2_X1 U72  (.A1(T_68),  .A2(T_16),  .ZN(T_72));
    NAND2_X1 U73  (.A1(T_70),  .A2(T_69),  .ZN(T_73));
    NAND2_X1 U74  (.A1(T_72),  .A2(T_71),  .ZN(T_74));
    NAND2_X1 U75  (.A1(T_74),  .A2(T_73),  .ZN(T_75));

    NOR2_X1  U76  (.A1(T_47),  .A2(x2),    .ZN(T_76));
    NAND2_X1 U77  (.A1(T_59),  .A2(T_6),   .ZN(T_77));
    NAND2_X1 U78  (.A1(T_66),  .A2(T_4),   .ZN(T_78));
    NAND2_X1 U79  (.A1(T_76),  .A2(T_55),  .ZN(T_79));
    NAND2_X1 U80  (.A1(T_77),  .A2(x4),    .ZN(T_80));
    NAND2_X1 U81  (.A1(T_79),  .A2(T_78),  .ZN(T_81));
    NOR2_X1  U82  (.A1(T_12),  .A2(x1),    .ZN(T_82));
    NAND2_X1 U83  (.A1(T_9),   .A2(x3),    .ZN(T_83));
    INV_X1   U84  (.A(T_82),               .ZN(T_84));
    NAND2_X1 U85  (.A1(T_81),  .A2(T_80),  .ZN(T_85));
    NAND2_X1 U86  (.A1(T_84),  .A2(T_83),  .ZN(T_86));
    NAND2_X1 U87  (.A1(T_86),  .A2(T_61),  .ZN(T_87));
    NAND2_X1 U88  (.A1(T_87),  .A2(T_85),  .ZN(T_88));

    NAND2_X1 U89  (.A1(T_49),  .A2(T_20),  .ZN(T_89));
    NAND2_X1 U90  (.A1(T_54),  .A2(T_4),   .ZN(T_90));
    NOR2_X1  U91  (.A1(x1),    .A2(x0),    .ZN(T_91));
    NAND2_X1 U92  (.A1(T_19),  .A2(x5),    .ZN(T_92));
    NAND2_X1 U93  (.A1(T_59),  .A2(T_12),  .ZN(T_93));
    NAND2_X1 U94  (.A1(T_89),  .A2(T_24),  .ZN(T_94));
    NAND2_X1 U95  (.A1(T_93),  .A2(T_16),  .ZN(T_95));
    INV_X1   U96  (.A(T_92),               .ZN(T_96));
    NAND2_X1 U97  (.A1(T_95),  .A2(T_90),  .ZN(T_97));
    NAND2_X1 U98  (.A1(T_95),  .A2(T_94),  .ZN(T_98));
    NOR2_X1  U99  (.A1(T_96),  .A2(T_91),  .ZN(T_99));
    NAND2_X1 U100 (.A1(T_99),  .A2(T_97),  .ZN(T_100));
    NAND2_X1 U101 (.A1(T_100), .A2(T_98),  .ZN(T_101));

    NAND2_X1 U102 (.A1(T_55),  .A2(T_32),  .ZN(T_102));
    NOR2_X1  U103 (.A1(T_52),  .A2(T_36),  .ZN(T_103));
    NOR2_X1  U104 (.A1(T_103), .A2(x4),    .ZN(T_104));
    NAND2_X1 U105 (.A1(T_36),  .A2(T_12),  .ZN(T_105));
    NOR2_X1  U106 (.A1(T_40),  .A2(T_24),  .ZN(T_106));
    NAND2_X1 U107 (.A1(T_18),  .A2(T_6),   .ZN(T_107));
    NAND2_X1 U108 (.A1(T_24),  .A2(T_17),  .ZN(T_108));
    NAND2_X1 U109 (.A1(T_104), .A2(T_102), .ZN(T_109));
    NAND2_X1 U110 (.A1(T_107), .A2(T_42),  .ZN(T_110));
    NOR2_X1  U111 (.A1(T_105), .A2(x5),    .ZN(T_111));
    NOR2_X1  U112 (.A1(T_108), .A2(T_14),  .ZN(T_112));
    NOR2_X1  U113 (.A1(T_112), .A2(T_111), .ZN(T_113));
    NAND2_X1 U114 (.A1(T_110), .A2(T_109), .ZN(T_114));
    NOR2_X1  U115 (.A1(T_106), .A2(T_91),  .ZN(T_115));
    NAND2_X1 U116 (.A1(T_115), .A2(T_113), .ZN(T_116));
    NAND2_X1 U117 (.A1(T_116), .A2(T_114), .ZN(T_117));

    assign f0 = T_117;
    assign f1 = T_101;
    assign f2 = T_88;
    assign f3 = T_75;
    assign f4 = T_64;
    assign f5 = T_31;

endmodule