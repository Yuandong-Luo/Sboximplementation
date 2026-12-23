module sbox_Piccolo (
    input  wire in0, in1, in2, in3,
    output wire out0, out1, out2, out3
);

    wire n9, n11, n13, n15;
	
    NOR2_X1  U1_nor  (.A1(in0),  .A2(in1),  .ZN(n9));
    XOR2_X1  U2_xor  (.A(in3),   .B(n9),    .Z(out0));
    NOR2_X1  U3_nor  (.A1(in1),  .A2(in2),  .ZN(n11));
    XOR2_X1  U4_xor  (.A(in0),   .B(n11),   .Z(out1));
    NOR2_X1  U5_nor  (.A1(in2),  .A2(out0), .ZN(n13));
    XNOR2_X1 U6_xnor (.A(in1),   .B(n13),   .ZN(out2));
    NOR2_X1  U7_nor  (.A1(out0), .A2(out1), .ZN(n15));
    XOR2_X1  U8_xor  (.A(in2),   .B(n15),   .Z(out3));

endmodule