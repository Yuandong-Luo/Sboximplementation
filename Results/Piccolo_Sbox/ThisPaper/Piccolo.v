module sbox_Piccolo(
  input  wire x0, x1, x2, x3,
  output wire f0, f1, f2, f3
);

  wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12;
  wire t13, t14, t15, t16, t17, t18, t19, t20, t21, t22, t23, t24;

  NOR2_X1  U0_nor   (.A1(x2),  .A2(x0),  .ZN(t0));
  NOR2_X1  U1_nor   (.A1(x3),  .A2(x1),  .ZN(t1));
  NOR2_X1  U2_nor   (.A1(t0),  .A2(x1),  .ZN(t2));
  NOR2_X1  U3_nor   (.A1(x3),  .A2(x2),  .ZN(t3));
  NOR2_X1  U4_nor   (.A1(t3),  .A2(t2),  .ZN(t4));
  NAND2_X1 U5_nand  (.A1(t1),  .A2(x0),  .ZN(t5));
  NOR2_X1  U6_nor   (.A1(t5),  .A2(x2),  .ZN(t6));
  NOR2_X1  U7_nor   (.A1(t1),  .A2(t0),  .ZN(t7));
  NOR2_X1  U8_nor   (.A1(x1),  .A2(x0),  .ZN(t8));
  NOR2_X1  U9_nor   (.A1(t6),  .A2(t4),  .ZN(t9));
  NAND2_X1 U10_nand (.A1(x2),  .A2(x0),  .ZN(t10));
  NAND2_X1 U11_nand (.A1(x3),  .A2(x1),  .ZN(t11));
  NAND2_X1 U12_nand (.A1(t11), .A2(t10), .ZN(t12));
  NOR2_X1  U13_nor  (.A1(t8),  .A2(x3),  .ZN(t13));
  NOR2_X1  U14_nor  (.A1(t13), .A2(x2),  .ZN(t14));
  INV_X1   U15_inv  (.A(t7),             .ZN(t15));
  NOR2_X1  U16_nor  (.A1(t15), .A2(t12), .ZN(t16));
  NOR2_X1  U17_nor  (.A1(t16), .A2(t14), .ZN(t17));
  NOR2_X1  U18_nor  (.A1(t8),  .A2(x0),  .ZN(t18));
  NOR2_X1  U19_nor  (.A1(t18), .A2(t2),  .ZN(t19));
  INV_X1   U20_inv  (.A(t8),             .ZN(t20));
  INV_X1   U21_inv  (.A(t19),            .ZN(t21));
  NOR2_X1  U22_nor  (.A1(t20), .A2(t1),  .ZN(t22));
  NOR2_X1  U23_nor  (.A1(t22), .A2(t13), .ZN(t23));
  NAND2_X1 U24_nand (.A1(t21), .A2(t10), .ZN(t24));

  assign f0 = t23;
  assign f1 = t24;
  assign f2 = t9;
  assign f3 = t17;

endmodule