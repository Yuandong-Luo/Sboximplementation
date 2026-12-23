module sbox_Rectangle (
  input  wire x0, x1, x2, x3, 
  output wire f0, f1, f2, f3  
);

  wire w_tmp1, w_tmp2, w_tmp3, w_tmp4, w_tmp5, w_tmp6, w_tmp7;
  wire w_f0_val, w_f1_val, w_f2_val, w_f3_val;

  NOR2_X1  U4_nor  (.A1(x2), .A2(x3), .ZN(w_tmp1));
  XOR2_X1  U5_xor  (.A(w_tmp1), .B(x0), .Z(w_tmp2));
  XOR2_X1  U6_xor  (.A(w_tmp2), .B(x1), .Z(w_tmp3));
  NOR2_X1  U7_nor  (.A1(x2), .A2(w_tmp2), .ZN(w_tmp4));
  XNOR2_X1 U8_xnor (.A(w_tmp4), .B(x3), .ZN(w_tmp5));
  XNOR2_X1 U9_xnor (.A(w_tmp3), .B(x2), .ZN(w_f3_val));
  XNOR2_X1 U10_xnor (.A(w_tmp5), .B(w_tmp3), .ZN(w_f2_val));
  NAND2_X1 U11_nand (.A1(w_tmp2), .A2(w_f3_val), .ZN(w_tmp6));
  XNOR2_X1 U12_xnor (.A(w_tmp6), .B(w_tmp5), .ZN(w_f1_val));
  NAND2_X1 U13_nand (.A1(w_f1_val), .A2(w_f3_val), .ZN(w_tmp7));
  XOR2_X1  U14_xor (.A(w_tmp7), .B(w_tmp2), .Z(w_f0_val));

  assign f0 = w_f0_val;
  assign f1 = w_f1_val;
  assign f2 = w_f2_val;
  assign f3 = w_f3_val;

endmodule