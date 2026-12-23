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

    wire T_0,  T_1,  T_2,  T_3,  T_4,  T_5,  T_6,  T_7,  T_8,  T_9;
    wire T_10, T_11, T_12, T_13, T_14, T_15;

    NOR2_X1 U0  (.A1(x0),   .A2(x1),   .ZN(T_0));
    XOR2_X1 U1  (.A(x3),    .B(T_0),   .Z(T_1));

    NOR2_X1 U2  (.A1(x4),   .A2(x5),   .ZN(T_2));
    XOR2_X1 U3  (.A(x7),    .B(T_2),   .Z(T_3));

    NOR2_X1 U4  (.A1(x5),   .A2(x6),   .ZN(T_4));
    XOR2_X1 U5  (.A(x1),    .B(T_4),   .Z(T_5));

    NOR2_X1 U6  (.A1(T_1),  .A2(T_3),  .ZN(T_6));
    XOR2_X1 U7  (.A(x2),    .B(T_6),   .Z(T_7));

    NOR2_X1 U8  (.A1(x4),   .A2(T_3),  .ZN(T_8));
    XOR2_X1 U9  (.A(x6),    .B(T_8),   .Z(T_9));

    NOR2_X1 U10 (.A1(T_5),  .A2(T_7),  .ZN(T_10));
    XOR2_X1 U11 (.A(x0),    .B(T_10),  .Z(T_11));

    NOR2_X1 U12 (.A1(T_1),  .A2(T_7),  .ZN(T_12));
    XOR2_X1 U13 (.A(x4),    .B(T_12),  .Z(T_13));

    NOR2_X1 U14 (.A1(T_9),  .A2(T_11), .ZN(T_14));
    XOR2_X1 U15 (.A(x5),    .B(T_14),  .Z(T_15));

    assign f0 = T_7;
    assign f1 = T_1;
    assign f2 = T_3;
    assign f3 = T_13;
    assign f4 = T_9;
    assign f5 = T_5;
    assign f6 = T_11;
    assign f7 = T_15;

endmodule