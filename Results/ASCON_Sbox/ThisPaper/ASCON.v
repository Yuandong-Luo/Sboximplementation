module sbox_ASCON (
    input  wire X_0, X_1, X_2, X_3, X_4,
    output wire Y_0, Y_1, Y_2, Y_3, Y_4
);
    wire T_0,  T_1,  T_2,  T_3,  T_4,  T_5,  T_6,  T_7,  T_8,  T_9;
    wire T_10, T_11, T_12, T_13, T_14, T_15, T_16, T_17, T_18, T_19;
    wire T_20, T_21, T_22, T_23, T_24, T_25, T_26, T_27, T_28, T_29;
    wire T_30, T_31, T_32, T_33, T_34, T_35, T_36, T_37, T_38, T_39;
    wire T_40, T_41, T_42, T_43, T_44, T_45, T_46, T_47, T_48, T_49;
    wire T_50;

    INV_X1   U0  (.A(X_0),  .ZN(T_0));
    NAND2_X1 U1  (.A1(X_3), .A2(X_0),  .ZN(T_1));
    INV_X1   U2  (.A(X_3),  .ZN(T_2));
    NAND2_X1 U3  (.A1(X_4), .A2(X_3),  .ZN(T_3));
    INV_X1   U4  (.A(T_3),  .ZN(T_4));
    NOR2_X1  U5  (.A1(T_3), .A2(X_0),  .ZN(T_5));
    NOR2_X1  U6  (.A1(X_2), .A2(X_1),  .ZN(T_6));
    NAND2_X1 U7  (.A1(T_2), .A2(T_0),  .ZN(T_7));
    NAND2_X1 U8  (.A1(T_7), .A2(T_1),  .ZN(T_8));
    NOR2_X1  U9  (.A1(X_4), .A2(X_3),  .ZN(T_9));
    NOR2_X1  U10 (.A1(T_9), .A2(T_4),  .ZN(T_10));
    NOR2_X1  U11 (.A1(T_7), .A2(X_4),  .ZN(T_11));
    NOR2_X1  U12 (.A1(T_11),.A2(T_5),  .ZN(T_12));
    NOR2_X1  U13 (.A1(T_10),.A2(X_1),  .ZN(T_13));
    NAND2_X1 U14 (.A1(X_2), .A2(X_1),  .ZN(T_14));
    NOR2_X1  U15 (.A1(T_5), .A2(X_1),  .ZN(T_15));
    NAND2_X1 U16 (.A1(T_14),.A2(X_1),  .ZN(T_16));
    NOR2_X1  U17 (.A1(T_15),.A2(T_8),  .ZN(T_17));
    INV_X1   U18 (.A(T_6),  .ZN(T_18));
    NOR2_X1  U19 (.A1(T_10),.A2(X_0),  .ZN(T_19));
    NAND2_X1 U20 (.A1(T_18),.A2(T_14), .ZN(T_20));
    NOR2_X1  U21 (.A1(T_20),.A2(T_19), .ZN(T_21));
    NAND2_X1 U22 (.A1(T_20),.A2(T_16), .ZN(T_22));
    NOR2_X1  U23 (.A1(T_22),.A2(T_12), .ZN(T_23));
    NOR2_X1  U24 (.A1(T_23),.A2(T_21), .ZN(T_24));
    NOR2_X1  U25 (.A1(T_17),.A2(T_13), .ZN(T_25));
    NOR2_X1  U26 (.A1(T_6), .A2(X_3),  .ZN(T_26));
    NAND2_X1 U27 (.A1(X_4), .A2(X_0),  .ZN(T_27));
    NOR2_X1  U28 (.A1(T_6), .A2(X_1),  .ZN(T_28));
    NOR2_X1  U29 (.A1(X_4), .A2(X_0),  .ZN(T_29));
    NAND2_X1 U30 (.A1(T_3), .A2(X_4),  .ZN(T_30));
    INV_X1   U31 (.A(T_29), .ZN(T_31));
    NOR2_X1  U32 (.A1(T_30),.A2(T_20), .ZN(T_32));
    NAND2_X1 U33 (.A1(T_31),.A2(T_27), .ZN(T_33));
    NOR2_X1  U34 (.A1(T_33),.A2(T_26), .ZN(T_34));
    NAND2_X1 U35 (.A1(T_30),.A2(T_16), .ZN(T_35));
    NOR2_X1  U36 (.A1(T_35),.A2(T_28), .ZN(T_36));
    INV_X1   U37 (.A(T_26), .ZN(T_37));
    NAND2_X1 U38 (.A1(T_14),.A2(X_3),  .ZN(T_38));
    NAND2_X1 U39 (.A1(T_38),.A2(T_37), .ZN(T_39));
    NAND2_X1 U40 (.A1(T_39),.A2(T_33), .ZN(T_40));
    NOR2_X1  U41 (.A1(T_36),.A2(T_32), .ZN(T_41));
    NAND2_X1 U42 (.A1(T_38),.A2(T_34), .ZN(T_42));
    NAND2_X1 U43 (.A1(T_42),.A2(T_40), .ZN(T_43));
    INV_X1   U44 (.A(T_41), .ZN(T_44));
    NOR2_X1  U45 (.A1(T_28),.A2(T_11), .ZN(T_45));
    NOR2_X1  U46 (.A1(T_45),.A2(T_8),  .ZN(T_46));
    NAND2_X1 U47 (.A1(T_10),.A2(X_1),  .ZN(T_47));
    NAND2_X1 U48 (.A1(T_8), .A2(T_6),  .ZN(T_48));
    NAND2_X1 U49 (.A1(T_48),.A2(T_47), .ZN(T_49));
    NOR2_X1  U50 (.A1(T_49),.A2(T_46), .ZN(T_50));

    assign Y_0 = T_50;
    assign Y_1 = T_43;
    assign Y_2 = T_44;
    assign Y_3 = T_24;
    assign Y_4 = T_25;
endmodule