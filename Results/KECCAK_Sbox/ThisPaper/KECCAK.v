module sbox_KECCAK(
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
    wire T_20, T_21, T_22, T_23, T_24, T_25, T_26, T_27;

    NAND2_X1 U0  (.A1(x4),   .A2(x2),   .ZN(T_0));
    NOR2_X1  U1  (.A1(T_0),  .A2(x3),   .ZN(T_1));
    NOR2_X1  U2  (.A1(x3),   .A2(x2),   .ZN(T_2));
    NAND2_X1 U3  (.A1(T_2),  .A2(x1),   .ZN(T_3));
    INV_X1   U4  (.A(x2),               .ZN(T_4));
    NOR2_X1  U5  (.A1(T_4),  .A2(x3),   .ZN(T_5));
    NAND2_X1 U6  (.A1(T_4),  .A2(x1),   .ZN(T_6));
    NAND2_X1 U7  (.A1(T_6),  .A2(x3),   .ZN(T_7));
    NAND2_X1 U8  (.A1(T_7),  .A2(T_3),  .ZN(T_8));
    NOR2_X1  U9  (.A1(T_5),  .A2(x4),   .ZN(T_9));
    NOR2_X1  U10 (.A1(T_9),  .A2(T_1),  .ZN(T_10));
    INV_X1   U11 (.A(x0),               .ZN(T_11));
    NOR2_X1  U12 (.A1(T_11), .A2(x1),   .ZN(T_12));
    NAND2_X1 U13 (.A1(x2),   .A2(x0),   .ZN(T_13));
    NOR2_X1  U14 (.A1(T_12), .A2(x2),   .ZN(T_14));
    NOR2_X1  U15 (.A1(T_13), .A2(x1),   .ZN(T_15));
    NOR2_X1  U16 (.A1(x1),   .A2(x0),   .ZN(T_16));
    NAND2_X1 U17 (.A1(T_11), .A2(x4),   .ZN(T_17));
    NAND2_X1 U18 (.A1(T_17), .A2(x1),   .ZN(T_18));
    NAND2_X1 U19 (.A1(T_16), .A2(x4),   .ZN(T_19));
    NAND2_X1 U20 (.A1(T_19), .A2(T_18), .ZN(T_20));
    NOR2_X1  U21 (.A1(T_15), .A2(T_14), .ZN(T_21));

    NOR2_X1  U22 (.A1(x4),   .A2(x0),   .ZN(T_22));
    NAND2_X1 U23 (.A1(T_22), .A2(x3),   .ZN(T_23));
    INV_X1   U24 (.A(x4),               .ZN(T_24));
    NAND2_X1 U25 (.A1(T_24), .A2(x3),   .ZN(T_25));
    NAND2_X1 U26 (.A1(T_25), .A2(x0),   .ZN(T_26));
    NAND2_X1 U27 (.A1(T_26), .A2(T_23), .ZN(T_27));

    assign f0 = T_27; 
    assign f1 = T_20; 
    assign f2 = T_21; 
    assign f3 = T_8;  
    assign f4 = T_10; 

endmodule