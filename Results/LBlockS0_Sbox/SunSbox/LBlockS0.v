module sbox_lblock_28gate_base (
    input  wire X_0, X_1, X_2, X_3,
    output wire Y_0, Y_1, Y_2, Y_3
);
    wire T_0, T_1, T_2, T_3, T_4, T_5, T_6, T_7, T_8, T_9;
    wire T_10, T_11, T_12, T_13, T_14, T_15, T_16, T_17, T_18, T_19;
    wire T_20, T_21, T_22, T_23, T_24, T_25, T_26, T_27;

    INV_X1   U0  (.A(X_0),   .ZN(T_0));
    NOR2_X1  U1  (.A1(X_1),  .A2(X_3),  .ZN(T_1));
    NOR2_X1  U2  (.A1(X_2),  .A2(X_3),  .ZN(T_2));
    NOR2_X1  U3  (.A1(X_2),  .A2(T_0),  .ZN(T_3));
    NAND2_X1 U4  (.A1(X_2),  .A2(X_3),  .ZN(T_4));
    INV_X1   U5  (.A(T_2),   .ZN(T_5));
    NOR2_X1  U6  (.A1(X_0),  .A2(X_1),  .ZN(T_6));
    NOR2_X1  U7  (.A1(T_0),  .A2(X_2),  .ZN(T_7));
    INV_X1   U8  (.A(T_4),   .ZN(T_8));
    NAND2_X1 U9  (.A1(T_0),  .A2(X_2),  .ZN(T_9));
    NOR2_X1  U10 (.A1(X_0),  .A2(X_3),  .ZN(T_10));
    NOR2_X1  U11 (.A1(T_5),  .A2(T_6),  .ZN(T_11));
    NOR2_X1  U12 (.A1(X_3),  .A2(T_7),  .ZN(T_12));
    NAND2_X1 U13 (.A1(X_1),  .A2(T_9),  .ZN(T_13));
    NOR2_X1  U14 (.A1(X_1),  .A2(T_10), .ZN(T_14));
    NOR2_X1  U15 (.A1(T_2),  .A2(T_8),  .ZN(T_15));
    NOR2_X1  U16 (.A1(T_1),  .A2(T_6),  .ZN(T_16));
    NOR2_X1  U17 (.A1(T_6),  .A2(T_9),  .ZN(T_17));
    NOR2_X1  U18 (.A1(T_4),  .A2(T_6),  .ZN(T_18));
    NOR2_X1  U19 (.A1(T_12), .A2(T_17), .ZN(T_19));
    NOR2_X1  U20 (.A1(T_14), .A2(T_17), .ZN(T_20));
    NOR2_X1  U21 (.A1(T_3),  .A2(T_13), .ZN(T_21));
    NAND2_X1 U22 (.A1(T_6),  .A2(T_15), .ZN(T_22));
    NOR2_X1  U23 (.A1(T_10), .A2(T_16), .ZN(T_23));
    NOR2_X1  U24 (.A1(T_11), .A2(T_18), .ZN(T_24));
    NOR2_X1  U25 (.A1(T_21), .A2(T_23), .ZN(T_25));
    NAND2_X1 U26 (.A1(T_22), .A2(T_24), .ZN(T_26));
    NAND2_X1 U27 (.A1(T_19), .A2(T_22), .ZN(T_27));

    assign Y_0 = T_27;
    assign Y_1 = T_20;
    assign Y_2 = T_25;
    assign Y_3 = T_26;
endmodule