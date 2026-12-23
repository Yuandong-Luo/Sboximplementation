module sbox_Skinny(
  input  wire x0, x1, x2, x3,
  output wire f0, f1, f2, f3
);

  wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13;
  wire t14, t15, t16, t17, t18, t19, t20, t21, t22, t23, t24, t25, t26, t27;

  
  INV_X1   U0_inv   (.A(x2),             .ZN(t0));
  INV_X1   U1_inv   (.A(x3),             .ZN(t1));
  NOR2_X1  U2_nor   (.A1(x0),  .A2(x1),  .ZN(t2));
  NOR2_X1  U3_nor   (.A1(x1),  .A2(x2),  .ZN(t3));
  INV_X1   U4_inv   (.A(t3),             .ZN(t4));
  NAND2_X1 U5_nand  (.A1(x0),  .A2(x2),  .ZN(t5));
  NOR2_X1  U6_nor   (.A1(x0),  .A2(x3),  .ZN(t6));
  NOR2_X1  U7_nor   (.A1(t0),  .A2(x3),  .ZN(t7));
  NOR2_X1  U8_nor   (.A1(t1),  .A2(x2),  .ZN(t8));
  NAND2_X1 U9_nand  (.A1(t0),  .A2(t1),  .ZN(t9));
  NOR2_X1  U10_nor  (.A1(t4),  .A2(t6),  .ZN(t10));
  NOR2_X1  U11_nor  (.A1(t1),  .A2(t2),  .ZN(t11));
  NOR2_X1  U12_nor  (.A1(x0),  .A2(t7),  .ZN(t12));
  NAND2_X1 U13_nand (.A1(x1),  .A2(t9),  .ZN(t13));
  NOR2_X1  U14_nor  (.A1(t2),  .A2(t4),  .ZN(t14));
  NOR2_X1  U15_nor  (.A1(x0),  .A2(t3),  .ZN(t15));
  INV_X1   U16_inv  (.A(t11),            .ZN(t16));
  NOR2_X1  U17_nor  (.A1(x3),  .A2(t3),  .ZN(t17));
  NAND2_X1 U18_nand (.A1(x1),  .A2(t5),  .ZN(t18));
  NOR2_X1  U19_nor  (.A1(t2),  .A2(t8),  .ZN(t19));
  NAND2_X1 U20_nand (.A1(t6),  .A2(t18), .ZN(t20));
  NOR2_X1  U21_nor  (.A1(t17), .A2(t19), .ZN(t21));
  NOR2_X1  U22_nor  (.A1(t14), .A2(t15), .ZN(t22));
  NAND2_X1 U23_nand (.A1(t10), .A2(t16), .ZN(t23));
  NOR2_X1  U24_nor  (.A1(t12), .A2(t18), .ZN(t24));
  NAND2_X1 U25_nand (.A1(t13), .A2(t23), .ZN(t25));
  NOR2_X1  U26_nor  (.A1(t21), .A2(t24), .ZN(t26));
  NAND2_X1 U27_nand (.A1(t20), .A2(t16), .ZN(t27));
  
  assign f0 = t27;
  assign f1 = t22;
  assign f2 = t25;
  assign f3 = t26;

endmodule