module sbox_Skinny (
    input  wire x0, x1, x2, x3,
    output wire f0, f1, f2, f3
);

    wire n9, n11, n13, n15;
    wire out0, out1, out2, out3;

    NOR2_X1  U1_nor  (.A1(x0),  .A2(x1),  .ZN(n9));
    XOR2_X1  U2_xor  (.A(x3),   .B(n9),   .Z(out0));
    NOR2_X1  U3_nor  (.A1(x1),  .A2(x2),  .ZN(n11));
    XOR2_X1  U4_xor  (.A(x0),   .B(n11),  .Z(out1));
    NOR2_X1  U5_nor  (.A1(x2),  .A2(out0),.ZN(n13));
    XOR2_X1  U6_xor  (.A(x1),   .B(n13),  .Z(out2));
    NOR2_X1  U7_nor  (.A1(out0),.A2(out1),.ZN(n15));
    XOR2_X1  U8_xor  (.A(x2),   .B(n15),  .Z(out3));

    assign f0 = out0;
    assign f1 = out1;
    assign f2 = out2;
    assign f3 = out3;

endmodule