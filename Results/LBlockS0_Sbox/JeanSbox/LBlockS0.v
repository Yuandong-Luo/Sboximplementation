module sbox_LBLOCK(
    input  wire in0, in1, in2, in3,
    output wire out0, out1, out2, out3
);

    wire tmp1, tmp2, tmp3, tmp4, tmp5, tmp6;

    NOR2_X1  U1_nor  (.A1(in0),  .A2(in1),  .ZN(tmp1));

    XNOR2_X1 U2_xnor (.A(tmp1),  .B(in2),   .ZN(tmp2));

    XOR2_X1  U3_xor  (.A(in3),   .B(tmp2),  .Z(out3));

    NAND2_X1 U4_nand (.A1(in1),  .A2(out3), .ZN(tmp3));

    XNOR2_X1 U5_xnor (.A(tmp3),  .B(in3),   .ZN(tmp4));

    NOR2_X1  U6_nor  (.A1(in0),  .A2(tmp4), .ZN(tmp5));

    XOR2_X1  U7_xor  (.A(tmp5),  .B(in1),   .Z(out1));

    XNOR2_X1 U8_xnor (.A(in0),   .B(tmp4),  .ZN(out2));

    NOR2_X1  U9_nor  (.A1(out3), .A2(out2), .ZN(tmp6));

    XNOR2_X1 U10_xnor(.A(tmp6),  .B(in0),   .ZN(out0));

endmodule