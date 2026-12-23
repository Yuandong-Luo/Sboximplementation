module sbox_Skinny (
  input  wire x0, x1, x2, x3,
  output wire f0, f1, f2, f3
);

  wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12;
  wire t13, t14, t15, t16, t17, t18, t19, t20, t21, t22, t23, t24;

 
  NAND2_X1 U0_nand  (.A1(x2),  .A2(x0),  .ZN(t0));
  NAND2_X1 U1_nand  (.A1(x3),  .A2(x1),  .ZN(t1));
  NOR2_X1  U2_nor   (.A1(x3),  .A2(x1),  .ZN(t2));
  NAND2_X1 U3_nand  (.A1(t1),  .A2(t0),  .ZN(t3));
  NOR2_X1  U4_nor   (.A1(x1),  .A2(x0),  .ZN(t4));
  NOR2_X1  U5_nor   (.A1(x3),  .A2(x2),  .ZN(t5));
  NOR2_X1  U6_nor   (.A1(t4),  .A2(x3),  .ZN(t6));
  NOR2_X1  U7_nor   (.A1(t6),  .A2(x2),  .ZN(t7));
  NOR2_X1  U8_nor   (.A1(x2),  .A2(x0),  .ZN(t8));
  NOR2_X1  U9_nor   (.A1(t8),  .A2(t2),  .ZN(t9));
  NOR2_X1  U10_nor  (.A1(t8),  .A2(x1),  .ZN(t10));
  INV_X1   U11_inv  (.A(t9),             .ZN(t11));
  NOR2_X1  U12_nor  (.A1(t11), .A2(t3),  .ZN(t12));
  NOR2_X1  U13_nor  (.A1(t12), .A2(t7),  .ZN(t13));
  NAND2_X1 U14_nand (.A1(t10), .A2(t5),  .ZN(t14));
  NOR2_X1  U15_nor  (.A1(t10), .A2(t5),  .ZN(t15));
  INV_X1   U16_inv  (.A(t15),            .ZN(t16));
  NAND2_X1 U17_nand (.A1(t16), .A2(t14), .ZN(t17));
  NOR2_X1  U18_nor  (.A1(t4),  .A2(x0),  .ZN(t18));
  NAND2_X1 U19_nand (.A1(t4),  .A2(x3),  .ZN(t19));
  INV_X1   U20_inv  (.A(t19),            .ZN(t20));
  NOR2_X1  U21_nor  (.A1(t18), .A2(t10), .ZN(t21));
  NOR2_X1  U22_nor  (.A1(t20), .A2(t6),  .ZN(t22));
  INV_X1   U23_inv  (.A(t21),            .ZN(t23));
  NAND2_X1 U24_nand (.A1(t23), .A2(t0),  .ZN(t24));

  assign f0 = t22;
  assign f1 = t24;
  assign f2 = t17;
  assign f3 = t13;

endmodule