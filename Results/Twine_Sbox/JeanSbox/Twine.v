module sbox_Twine (
    input  wire in0, in1, in2, in3,
    output wire out0, out1, out2, out3
);

    wire tmp1, tmp2, tmp3, tmp4, tmp5, tmp6, tmp7, tmp8;
    wire tmp9, tmp10, tmp11, tmp12, tmp13;

  
    INV_X1   U1_inv   (.A(in2),             .ZN(tmp1));
    NOR2_X1  U2_nor   (.A1(in3),  .A2(tmp1),  .ZN(tmp2));
    NOR2_X1  U3_nor   (.A1(tmp2), .A2(in0),   .ZN(tmp3));
    XOR2_X1  U4_xor   (.A(tmp3),  .B(in1),    .Z(tmp4));
    NAND2_X1 U5_nand  (.A1(tmp1), .A2(in3),   .ZN(tmp5));
    NAND2_X1 U6_nand  (.A1(tmp5), .A2(tmp4),  .ZN(tmp6));
    XNOR2_X1 U7_xnor  (.A(tmp6),  .B(in0),    .ZN(tmp7));
    NAND2_X1 U8_nand  (.A1(tmp7), .A2(tmp4),  .ZN(tmp8));
    XOR2_X1  U9_xor   (.A(tmp8),  .B(tmp1),   .Z(out1));
    NOR2_X1  U10_nor  (.A1(in3),  .A2(out1),  .ZN(tmp9));
    XOR2_X1  U11_xor  (.A(tmp9),  .B(tmp4),   .Z(tmp10));
    NOR2_X1  U12_nor  (.A1(out1), .A2(tmp10), .ZN(tmp11));
    NOR2_X1  U13_nor  (.A1(tmp11),.A2(tmp7),  .ZN(tmp12));
    XOR2_X1  U14_xor  (.A(tmp12), .B(in3),    .Z(out2));
    INV_X1   U15_inv  (.A(tmp10),             .ZN(out3));
    NAND2_X1 U16_nand (.A1(out3), .A2(out2),  .ZN(tmp13));
    XNOR2_X1 U17_xnor (.A(tmp13), .B(tmp7),   .ZN(out0));

endmodule