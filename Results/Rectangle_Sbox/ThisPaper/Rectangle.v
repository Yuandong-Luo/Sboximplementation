module sbox_Rectangle (
  input  wire x0, x1, x2, x3,
  output wire f0, f1, f2, f3
);

  wire t0, t1, t2, t3, t4, t5, t6, t7;
  wire t8, t9, t10, t11, t12, t13, t14, t15;
  wire t16, t17, t18, t19, t20, t21, t22, t23;
  wire t24, t25, t26, t27, t28, t29, t30, t31;

  NAND2_X1 U0_nand (.A1(x3), .A2(x1), .ZN(t0));
  INV_X1   U1_inv  (.A(x2), .ZN(t1));
  INV_X1   U2_inv  (.A(t0), .ZN(t2));
  NAND2_X1 U3_nand (.A1(t1), .A2(x3), .ZN(t3));
  NOR2_X1  U4_nor  (.A1(x3), .A2(x1), .ZN(t4));
  NOR2_X1  U5_nor  (.A1(t1), .A2(x0), .ZN(t5));
  NOR2_X1  U6_nor  (.A1(t4), .A2(t2), .ZN(t6));
  NOR2_X1  U7_nor  (.A1(t6), .A2(t5), .ZN(t7));
  NAND2_X1 U8_nand (.A1(t6), .A2(t5), .ZN(t8));
  INV_X1   U9_inv  (.A(t7), .ZN(t9));
  NOR2_X1  U10_nor (.A1(x1), .A2(x0), .ZN(t10));
  INV_X1   U11_inv (.A(t10), .ZN(t11));
  NAND2_X1 U12_nand(.A1(x1), .A2(x0), .ZN(t12));
  NAND2_X1 U13_nand(.A1(t12), .A2(t11), .ZN(t13));
  NAND2_X1 U14_nand(.A1(t13), .A2(t3), .ZN(t14));
  NOR2_X1  U15_nor (.A1(t13), .A2(t3), .ZN(t15));
  INV_X1   U16_inv (.A(t14), .ZN(t16));
  NAND2_X1 U17_nand(.A1(t9), .A2(t8), .ZN(t17));
  NOR2_X1  U18_nor (.A1(t16), .A2(t15), .ZN(t18));
  NOR2_X1  U19_nor (.A1(t3), .A2(t2), .ZN(t19));
  NAND2_X1 U20_nand(.A1(t12), .A2(x3), .ZN(t20));
  NAND2_X1 U21_nand(.A1(t1), .A2(x0), .ZN(t21));
  NOR2_X1  U22_nor (.A1(t11), .A2(t1), .ZN(t22));
  NAND2_X1 U23_nand(.A1(t11), .A2(t0), .ZN(t23));
  NOR2_X1  U24_nor (.A1(t4), .A2(t1), .ZN(t24));
  NAND2_X1 U25_nand(.A1(t21), .A2(t20), .ZN(t25));
  NOR2_X1  U26_nor (.A1(t25), .A2(t22), .ZN(t26));
  NOR2_X1  U27_nor (.A1(t24), .A2(t23), .ZN(t27));
  NAND2_X1 U28_nand(.A1(t24), .A2(t23), .ZN(t28));
  NOR2_X1  U29_nor (.A1(t26), .A2(t19), .ZN(t29));
  INV_X1   U30_inv (.A(t28), .ZN(t30));
  NOR2_X1  U31_nor (.A1(t30), .A2(t27), .ZN(t31));

  assign f0 = t29; 
  assign f1 = t31; 
  assign f2 = t17; 
  assign f3 = t18; 

endmodule