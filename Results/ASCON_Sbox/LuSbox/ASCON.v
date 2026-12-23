module sbox_ASCON (
  input  wire x0, x1, x2, x3, x4,
  output wire y0, y1, y2, y3, y4
);

  wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9;
  wire t10, t11, t12, t13, t14;
  
  XNOR2_X1 U_t0 (.A(x1), .B(x2), .ZN(t0));
  XNOR2_X1 U_t1 (.A(x0), .B(x4), .ZN(t1));
  NOR2_X1  U_t2 (.A1(x1), .A2(t0), .ZN(t2));
  XOR2_X1  U_t3 (.A(x3), .B(x4), .Z(t3));
  XNOR2_X1 U_t4 (.A(t1), .B(t2), .ZN(t4));
  NAND2_X1 U_t5 (.A1(x3), .A2(t0), .ZN(t5));
  XNOR2_X1 U_t6 (.A(x1), .B(t5), .ZN(t6));
  NOR2_X1  U_t7 (.A1(x0), .A2(t3), .ZN(t7));
  wire t8_nand;
  NAND2_X1 U_t8_nand (.A1(x4), .A2(t3), .ZN(t8_nand));
  INV_X1   U_t8_inv  (.A(t8_nand), .ZN(t8));
  XOR2_X1  U_t9 (.A(t0), .B(t8), .Z(t9));
  NOR2_X1  U_t10(.A1(x1), .A2(t4), .ZN(t10));
  XOR2_X1  U_t11(.A(t0), .B(t7), .Z(t11));
  XNOR2_X1 U_t12(.A(t3), .B(t10), .ZN(t12));
  XOR2_X1  U_t13(.A(t4), .B(t12), .Z(t13));
  XOR2_X1  U_t14(.A(t4), .B(t6), .Z(t14));
  
  assign y0 = t12;
  assign y1 = t14;
  assign y2 = t9;
  assign y3 = t11;
  assign y4 = t13;

endmodule