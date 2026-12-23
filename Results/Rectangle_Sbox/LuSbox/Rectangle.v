module sbox_Rectangle (
  input  wire x0, x1, x2, x3,
  output wire f0, f1, f2, f3
);


  wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10;

  NOR2_X1  U0_nor  (.A1(x0), .A2(x1), .ZN(t0));
  XNOR2_X1 U1_xnor (.A(x3),  .B(t0),  .ZN(t1));
  XNOR2_X1 U2_xnor (.A(x2),  .B(t1),  .ZN(t2));
  XNOR2_X1 U3_xnor (.A(x1),  .B(t2),  .ZN(t3));
  XNOR2_X1 U4_xnor (.A(x0),  .B(t3),  .ZN(t4));
  NAND2_X1 U5_nand (.A1(t1), .A2(x2), .ZN(t5));
  XNOR2_X1 U6_xnor (.A(t4),  .B(t5),  .ZN(t6));
  NOR2_X1  U7_nor  (.A1(x1), .A2(t1), .ZN(t7));
  NAND2_X1 U8_nand (.A1(t3), .A2(t6), .ZN(t8));
  XNOR2_X1 U9_xnor (.A(t1),  .B(t8),  .ZN(t9));
  XNOR2_X1 U10_xnor(.A(t4),  .B(t7),  .ZN(t10));

  assign f0 = t3;
  assign f1 = t10;
  assign f2 = t6;
  assign f3 = t9;

endmodule