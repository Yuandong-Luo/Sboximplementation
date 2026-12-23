module sbox_Piccolo(
  input  wire x0, x1, x2, x3,
  output wire f0, f1, f2, f3
);

  wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12;
  wire t13, t14, t15, t16, t17, t18, t19, t20, t21, t22, t23, t24, t25;

  
  NOR2_X1  U0_nor   (.A1(x0),  .A2(x1),  .ZN(t0));
  NOR2_X1  U1_nor   (.A1(x0),  .A2(x3),  .ZN(t1));
  NOR2_X1  U2_nor   (.A1(x1),  .A2(x2),  .ZN(t2));
  NOR2_X1  U3_nor   (.A1(x0),  .A2(x2),  .ZN(t3));
  NOR2_X1  U4_nor   (.A1(x2),  .A2(x3),  .ZN(t4));
  NOR2_X1  U5_nor   (.A1(x1),  .A2(x3),  .ZN(t5));
  NOR2_X1  U6_nor   (.A1(t3),  .A2(x1),  .ZN(t6));
  NOR2_X1  U7_nor   (.A1(t2),  .A2(x3),  .ZN(t7));
  NOR2_X1  U8_nor   (.A1(t0),  .A2(t3),  .ZN(t8));
  NOR2_X1  U9_nor   (.A1(x2),  .A2(t5),  .ZN(t9));
  NOR2_X1  U10_nor  (.A1(t0),  .A2(t1),  .ZN(t10));
  INV_X1   U11_inv  (.A(t8),             .ZN(t11));
  NAND2_X1 U12_nand (.A1(t0),  .A2(t3),  .ZN(t12));
  NAND2_X1 U13_nand (.A1(x0),  .A2(t2),  .ZN(t13));
  NOR2_X1  U14_nor  (.A1(x3),  .A2(t1),  .ZN(t14));
  INV_X1   U15_inv  (.A(t9),             .ZN(t15));
  NAND2_X1 U16_nand (.A1(x0),  .A2(t13), .ZN(t16));
  NOR2_X1  U17_nor  (.A1(t6),  .A2(t4),  .ZN(t17));
  NAND2_X1 U18_nand (.A1(t10), .A2(t15), .ZN(t18));
  NAND2_X1 U19_nand (.A1(t7),  .A2(t11), .ZN(t19));
  NOR2_X1  U20_nor  (.A1(t10), .A2(t5),  .ZN(t20));
  NOR2_X1  U21_nor  (.A1(t9),  .A2(t13), .ZN(t21));
  NAND2_X1 U22_nand (.A1(t18), .A2(t19), .ZN(t22));
  NAND2_X1 U23_nand (.A1(t16), .A2(t12), .ZN(t23));
  NOR2_X1  U24_nor  (.A1(t17), .A2(t21), .ZN(t24));
  NOR2_X1  U25_nor  (.A1(t20), .A2(t14), .ZN(t25));

  assign f0 = t25;
  assign f1 = t23;
  assign f2 = t24;
  assign f3 = t22;

endmodule