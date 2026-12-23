module sbox_ascon (
    input  wire X_0, X_1, X_2, X_3, X_4,
    output wire Y_0, Y_1, Y_2, Y_3, Y_4
);
    wire T_0, T_1, T_2, T_3, T_4, T_5, T_6, T_7, T_8, T_9;
    wire T_10, T_11, T_12, T_13, T_14;

    XNOR2_X1 U0  (.A1(X_0), .A2(X_4), .ZN(T_0));
    XNOR2_X1 U1  (.A1(X_1), .A2(X_2), .ZN(T_1));
    NOR2_X1  U2  (.A1(X_1), .A2(T_1), .ZN(T_2));
    XOR2_X1  U3  (.A1(X_3), .A2(X_4), .ZN(T_3));
    XNOR2_X1 U4  (.A1(T_0), .A2(T_2), .ZN(T_4));
    NAND2_X1 U5  (.A1(X_3), .A2(T_1), .ZN(T_5));
    XNOR2_X1 U6  (.A1(X_1), .A2(T_4), .ZN(T_6));
    NOR2_X1  U7  (.A1(X_1), .A2(T_4), .ZN(T_7));
    AND2_X1  U8  (.A1(X_4), .A2(T_3), .ZN(T_8));
    XOR2_X1  U9  (.A1(T_1), .A2(T_8), .ZN(T_9));
    NOR2_X1  U10 (.A1(X_0), .A2(T_3), .ZN(T_10));
    XOR2_X1  U11 (.A1(T_1), .A2(T_10), .ZN(T_11));
    XNOR2_X1 U12 (.A1(T_3), .A2(T_7), .ZN(T_12));
    XOR2_X1  U13 (.A1(T_4), .A2(T_12), .ZN(T_13));
    XOR2_X1  U14 (.A1(T_5), .A2(T_6), .ZN(T_14));

    assign Y_0 = T_12;
    assign Y_1 = T_14;
    assign Y_2 = T_9;
    assign Y_3 = T_11;
    assign Y_4 = T_13;
endmodule