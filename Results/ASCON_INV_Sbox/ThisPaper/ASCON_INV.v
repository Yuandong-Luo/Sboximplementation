module sbox_ASCON_INV(
    input  wire x0,
    input  wire x1,
    input  wire x2,
    input  wire x3,
    input  wire x4,
    output wire f0,
    output wire f1,
    output wire f2,
    output wire f3,
    output wire f4
);

    wire T_0,  T_1,  T_2,  T_3,  T_4,  T_5,  T_6,  T_7,  T_8,  T_9;
    wire T_10, T_11, T_12, T_13, T_14, T_15, T_16, T_17, T_18, T_19;
    wire T_20, T_21, T_22, T_23, T_24, T_25, T_26, T_27, T_28, T_29;
    wire T_30, T_31, T_32, T_33, T_34, T_35, T_36, T_37, T_38, T_39;
    wire T_40, T_41, T_42, T_43, T_44, T_45, T_46, T_47, T_48, T_49;
    wire T_50, T_51, T_52, T_53, T_54, T_55, T_56, T_57, T_58, T_59;
    wire T_60, T_61, T_62, T_63, T_64, T_65, T_66, T_67, T_68, T_69;
    wire T_70, T_71;

    NAND2_X1 U0  (.A1(x1),   .A2(x0),   .ZN(T_0));
    NOR2_X1  U1  (.A1(x3),   .A2(x2),   .ZN(T_1));
    NOR2_X1  U2  (.A1(x2),   .A2(x1),   .ZN(T_2));
    NAND2_X1 U3  (.A1(x4),   .A2(x2),   .ZN(T_3));
    NAND2_X1 U4  (.A1(T_3),  .A2(T_0),  .ZN(T_4));
    NOR2_X1  U5  (.A1(T_3),  .A2(T_0),  .ZN(T_5));
    INV_X1   U6  (.A(x3),               .ZN(T_6));
    NOR2_X1  U7  (.A1(T_2),  .A2(x1),   .ZN(T_7));
    NAND2_X1 U8  (.A1(T_3),  .A2(x3),   .ZN(T_8));
    NAND2_X1 U9  (.A1(T_8),  .A2(x0),   .ZN(T_9));
    NOR2_X1  U10 (.A1(T_4),  .A2(T_1),  .ZN(T_10));
    NAND2_X1 U11 (.A1(T_6),  .A2(T_4),  .ZN(T_11));
    NAND2_X1 U12 (.A1(T_11), .A2(T_9),  .ZN(T_12));
    NOR2_X1  U13 (.A1(T_5),  .A2(T_2),  .ZN(T_13));
    NAND2_X1 U14 (.A1(T_9),  .A2(T_7),  .ZN(T_14));
    NAND2_X1 U15 (.A1(T_14), .A2(T_10), .ZN(T_15));
    NAND2_X1 U16 (.A1(T_13), .A2(T_12), .ZN(T_16));
    NAND2_X1 U17 (.A1(T_16), .A2(T_15), .ZN(T_17));

    NAND2_X1 U18 (.A1(T_2),  .A2(x4),   .ZN(T_18));
    NAND2_X1 U19 (.A1(x4),   .A2(x3),   .ZN(T_19));
    NAND2_X1 U20 (.A1(T_19), .A2(T_2),  .ZN(T_20));
    NAND2_X1 U21 (.A1(T_3),  .A2(x0),   .ZN(T_21));
    NAND2_X1 U22 (.A1(T_21), .A2(x2),   .ZN(T_22));
    NAND2_X1 U23 (.A1(T_22), .A2(T_20), .ZN(T_23));
    NOR2_X1  U24 (.A1(T_2),  .A2(x3),   .ZN(T_24));
    NAND2_X1 U25 (.A1(T_24), .A2(T_22), .ZN(T_25));
    NAND2_X1 U26 (.A1(T_18), .A2(T_6),  .ZN(T_26));
    NAND2_X1 U27 (.A1(T_26), .A2(T_23), .ZN(T_27));
    NAND2_X1 U28 (.A1(T_27), .A2(T_25), .ZN(T_28));

    NAND2_X1 U29 (.A1(x3),   .A2(x2),   .ZN(T_29));
    INV_X1   U30 (.A(x1),               .ZN(T_30));
    NAND2_X1 U31 (.A1(T_30), .A2(T_29), .ZN(T_31));
    NAND2_X1 U32 (.A1(T_29), .A2(x3),   .ZN(T_32));
    NAND2_X1 U33 (.A1(T_3),  .A2(x4),   .ZN(T_33));
    NAND2_X1 U34 (.A1(T_33), .A2(T_31), .ZN(T_34));
    NAND2_X1 U35 (.A1(T_21), .A2(T_2),  .ZN(T_35));
    NAND2_X1 U36 (.A1(T_6),  .A2(T_0),  .ZN(T_36));
    NAND2_X1 U37 (.A1(T_36), .A2(T_29), .ZN(T_37));
    NAND2_X1 U38 (.A1(T_35), .A2(T_34), .ZN(T_38));
    NAND2_X1 U39 (.A1(T_32), .A2(x1),   .ZN(T_39));
    NAND2_X1 U40 (.A1(T_39), .A2(T_9),  .ZN(T_40));
    NAND2_X1 U41 (.A1(T_0),  .A2(x4),   .ZN(T_41));
    NAND2_X1 U42 (.A1(T_41), .A2(T_30), .ZN(T_42));
    NAND2_X1 U43 (.A1(T_42), .A2(T_37), .ZN(T_43));
    NAND2_X1 U44 (.A1(T_43), .A2(T_38), .ZN(T_44));
    INV_X1   U45 (.A(T_41),             .ZN(T_45));
    NAND2_X1 U46 (.A1(T_45), .A2(T_40), .ZN(T_46));
    NAND2_X1 U47 (.A1(T_46), .A2(T_44), .ZN(T_47));

    NOR2_X1  U48 (.A1(x4),   .A2(x0),   .ZN(T_48));
    NAND2_X1 U49 (.A1(x4),   .A2(x0),   .ZN(T_49));
    INV_X1   U50 (.A(T_29),             .ZN(T_50));
    NAND2_X1 U51 (.A1(T_50), .A2(x1),   .ZN(T_51));
    NAND2_X1 U52 (.A1(x2),   .A2(x0),   .ZN(T_52));
    NAND2_X1 U53 (.A1(T_52), .A2(T_49), .ZN(T_53));
    NOR2_X1  U54 (.A1(T_53), .A2(T_48), .ZN(T_54));
    NAND2_X1 U55 (.A1(T_51), .A2(T_31), .ZN(T_55));
    NAND2_X1 U56 (.A1(T_55), .A2(T_54), .ZN(T_56));
    NAND2_X1 U57 (.A1(T_53), .A2(T_31), .ZN(T_57));
    NAND2_X1 U58 (.A1(T_48), .A2(T_31), .ZN(T_58));
    NAND2_X1 U59 (.A1(T_58), .A2(T_57), .ZN(T_59));
    NAND2_X1 U60 (.A1(T_59), .A2(T_51), .ZN(T_60));
    NAND2_X1 U61 (.A1(T_60), .A2(T_56), .ZN(T_61));

    NAND2_X1 U62 (.A1(T_30), .A2(T_8),  .ZN(T_62));
    NAND2_X1 U63 (.A1(T_0),  .A2(x1),   .ZN(T_63));
    NOR2_X1  U64 (.A1(T_63), .A2(T_1),  .ZN(T_64));
    NAND2_X1 U65 (.A1(T_29), .A2(x2),   .ZN(T_65));
    NAND2_X1 U66 (.A1(T_65), .A2(T_32), .ZN(T_66));
    NAND2_X1 U67 (.A1(T_66), .A2(T_18), .ZN(T_67));
    NAND2_X1 U68 (.A1(T_64), .A2(T_33), .ZN(T_68));
    NAND2_X1 U69 (.A1(T_62), .A2(T_21), .ZN(T_69));
    NAND2_X1 U70 (.A1(T_69), .A2(T_67), .ZN(T_70));
    NAND2_X1 U71 (.A1(T_70), .A2(T_68), .ZN(T_71));

    assign f0 = T_71;
    assign f1 = T_61;
    assign f2 = T_47;
    assign f3 = T_28;
    assign f4 = T_17;

endmodule