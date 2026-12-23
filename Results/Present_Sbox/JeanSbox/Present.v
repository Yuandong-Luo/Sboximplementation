module sbox_Present (
  input  wire in0, in1, in2, in3,
  output wire out0, out1, out2, out3
);

  wire tmp1_n; 
  wire tmp1, tmp2, tmp3, tmp4, tmp5;
  wire tmp6, tmp7, tmp8, tmp9, tmp10;

  NOR2_X1  U_nor_tmp1_n (.A1(in1), .A2(in3), .ZN(tmp1_n));
  INV_X1   U_inv_tmp1   (.A(tmp1_n), .ZN(tmp1));
  XNOR2_X1 U_xnor_tmp2 (.A(tmp1), .B(in2), .ZN(tmp2));
  NOR2_X1  U_nor_tmp3  (.A1(in1), .A2(tmp2), .ZN(tmp3));
  XNOR2_X1 U_xnor_tmp4 (.A(tmp3), .B(in0), .ZN(tmp4));
  XNOR2_X1 U_xnor_tmp5 (.A(tmp4), .B(in3), .ZN(tmp5));
  INV_X1   U_inv_tmp6  (.A(tmp4), .ZN(tmp6));
  NOR2_X1  U_nor_tmp7  (.A1(tmp2), .A2(tmp6), .ZN(tmp7));
  NOR2_X1  U_nor_tmp8  (.A1(tmp7), .A2(tmp5), .ZN(tmp8));
  XNOR2_X1 U_xnor_out2 (.A(tmp8), .B(in1), .ZN(out2));
  XNOR2_X1 U_xnor_out3 (.A(tmp2), .B(tmp5), .ZN(out3));
  NOR2_X1  U_nor_tmp9  (.A1(out2), .A2(tmp6), .ZN(tmp9));
  XNOR2_X1 U_xnor_out1 (.A(tmp9), .B(tmp2), .ZN(out1));
  NOR3_X1  U_nor3_tmp10(.A1(out1), .A2(out2), .A3(out3), .ZN(tmp10));
  XNOR2_X1 U_xnor_out0 (.A(tmp10), .B(tmp6), .ZN(out0));

endmodule