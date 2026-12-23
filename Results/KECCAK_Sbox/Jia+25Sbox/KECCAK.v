module sbox_KECCAK(
  input  wire x0, x1, x2, x3, x4,
  output wire f0, f1, f2, f3, f4
);

  wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12;

  INV_X1   U0_inv   (.A(x0),  .ZN(t0));
  INV_X1   U1_inv   (.A(x2),  .ZN(t1));
  INV_X1   U2_inv   (.A(x4),  .ZN(t2));
  NOR2_X1  U3_nor   (.A1(x1), .A2(t0), .ZN(t3));
  NAND2_X1 U4_nand  (.A1(x1), .A2(t1), .ZN(t4));
  NOR2_X1  U5_nor   (.A1(x3), .A2(t1), .ZN(t5));
  NAND2_X1 U6_nand  (.A1(x3), .A2(t2), .ZN(t6));
  NAND2_X1 U7_nand  (.A1(x4), .A2(t0), .ZN(t7));
  XNOR2_X1 U8_xnor  (.A(t1),  .B(t3), .ZN(t8));
  XNOR2_X1 U9_xnor  (.A(x3),  .B(t4), .ZN(t9));
  XNOR2_X1 U10_xnor (.A(t2),  .B(t5), .ZN(t10));
  XNOR2_X1 U11_xnor (.A(x0),  .B(t6), .ZN(t11));
  XNOR2_X1 U12_xnor (.A(x1),  .B(t7), .ZN(t12));

  assign f0 = t11;
  assign f1 = t12;
  assign f2 = t8;
  assign f3 = t9;
  assign f4 = t10;

endmodule