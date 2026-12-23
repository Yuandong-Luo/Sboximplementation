module sbox_KECCAK_INV (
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
    wire T_30, T_31, T_32, T_33, T_34;

    INV_X1   U0  (.A(x2),             .ZN(T_0)); 
    INV_X1   U1  (.A(x4),             .ZN(T_1)); 
    AND2_X1  U2  (.A1(x1),  .A2(T_0), .ZN(T_2)); 
    AND2_X1  U3  (.A1(T_2), .A2(T_1), .ZN(T_3)); 
    AND2_X1  U4  (.A1(x3),  .A2(T_1), .ZN(T_4)); 
    XOR2_X1  U5  (.A(T_3),  .B(T_4),  .Z(T_5));  
    XOR2_X1  U6  (.A(T_5),  .B(x0),   .Z(T_6));  

    INV_X1   U7  (.A(x0),             .ZN(T_7)); 
    INV_X1   U8  (.A(x3),             .ZN(T_8)); 
    AND2_X1  U9  (.A1(x2),  .A2(T_7), .ZN(T_9)); 
    AND2_X1  U10 (.A1(T_9), .A2(T_8), .ZN(T_10)); 
    AND2_X1  U11 (.A1(x4),  .A2(T_7), .ZN(T_11)); 
    XOR2_X1  U12 (.A(T_10), .B(T_11), .Z(T_12)); 
    XOR2_X1  U13 (.A(T_12), .B(x1),   .Z(T_13)); 

    INV_X1   U14 (.A(x1),             .ZN(T_14)); 
    AND2_X1  U15 (.A1(x0),  .A2(T_14),.ZN(T_15)); 
    INV_X1   U16 (.A(x4),             .ZN(T_16)); 
    AND2_X1  U17 (.A1(x3),  .A2(T_14),.ZN(T_17)); 
    AND2_X1  U18 (.A1(T_17),.A2(T_16),.ZN(T_18)); 
    XOR2_X1  U19 (.A(T_15), .B(T_18), .Z(T_19)); 
    XOR2_X1  U20 (.A(T_19), .B(x2),   .Z(T_20)); 

    INV_X1   U21 (.A(x2),             .ZN(T_21)); 
    AND2_X1  U22 (.A1(x1),  .A2(T_21),.ZN(T_22));
    INV_X1   U23 (.A(x0),             .ZN(T_23)); 
    AND2_X1  U24 (.A1(x4),  .A2(T_23),.ZN(T_24)); 
    AND2_X1  U25 (.A1(T_24),.A2(T_21),.ZN(T_25)); 
    XOR2_X1  U26 (.A(T_22), .B(T_25), .Z(T_26)); 
    XOR2_X1  U27 (.A(T_26), .B(x3),   .Z(T_27)); 

    INV_X1   U28 (.A(x1),             .ZN(T_28)); 
    INV_X1   U29 (.A(x3),             .ZN(T_29)); 
    AND2_X1  U30 (.A1(x0),  .A2(T_28),.ZN(T_30)); 
    AND2_X1  U31 (.A1(T_30),.A2(T_29),.ZN(T_31));
    AND2_X1  U32 (.A1(x2),  .A2(T_29),.ZN(T_32)); 
    XOR2_X1  U33 (.A(T_31), .B(T_32), .Z(T_33)); 
    XOR2_X1  U34 (.A(T_33), .B(x4),   .Z(T_34)); 

    assign f0 = T_6;
    assign f1 = T_13;
    assign f2 = T_20;
    assign f3 = T_27;
    assign f4 = T_34;

endmodule