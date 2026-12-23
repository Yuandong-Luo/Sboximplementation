module sbox_Twine (
  input  wire x0, x1, x2, x3,
  output wire f0, f1, f2, f3
);

  wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9;
  wire t10, t11, t12, t13, t14, t15, t16, t17, t18, t19;
  wire t20, t21, t22, t23, t24, t25, t26, t27, t28, t29;
  wire t30, t31, t32, t33, t34, t35, t36, t37, t38, t39, t40;

  INV_X1   U0_inv   (.A(x0),             .ZN(t0));
  INV_X1   U1_inv   (.A(x2),             .ZN(t1));
  INV_X1   U2_inv   (.A(x3),             .ZN(t2));
  NAND2_X1 U3_nand  (.A1(x1),  .A2(x2),  .ZN(t3));
  INV_X1   U4_inv   (.A(t3),             .ZN(t4));
  NAND2_X1 U5_nand  (.A1(x0),  .A2(x2),  .ZN(t5));
  NAND2_X1 U6_nand  (.A1(x0),  .A2(x1),  .ZN(t6));
  NAND2_X1 U7_nand  (.A1(t0),  .A2(t1),  .ZN(t7));
  NOR2_X1  U8_nor   (.A1(x2),  .A2(x3),  .ZN(t8));
  NAND2_X1 U9_nand  (.A1(x2),  .A2(t2),  .ZN(t9));
  NOR2_X1  U10_nor  (.A1(x2),  .A2(t2),  .ZN(t10));
  NAND2_X1 U11_nand (.A1(x0),  .A2(t2),  .ZN(t11));
  NOR2_X1  U12_nor  (.A1(x0),  .A2(x1),  .ZN(t12));
  NOR2_X1  U13_nor  (.A1(x1),  .A2(x2),  .ZN(t13));
  INV_X1   U14_inv  (.A(t5),             .ZN(t14));
  NOR2_X1  U15_nor  (.A1(x1),  .A2(x3),  .ZN(t15));
  INV_X1   U16_inv  (.A(t11),            .ZN(t16));
  NAND2_X1 U17_nand (.A1(t2),  .A2(x2),  .ZN(t17));
  INV_X1   U18_inv  (.A(t6),             .ZN(t18));
  NAND2_X1 U19_nand (.A1(x1),  .A2(x3),  .ZN(t19));
  NAND2_X1 U20_nand (.A1(t5),  .A2(t19), .ZN(t20));
  NOR2_X1  U21_nor  (.A1(t6),  .A2(t9),  .ZN(t21));
  NAND2_X1 U22_nand (.A1(t12), .A2(t17), .ZN(t22));
  NOR2_X1  U23_nor  (.A1(t8),  .A2(t18), .ZN(t23));
  NOR2_X1  U24_nor  (.A1(t4),  .A2(t16), .ZN(t24));
  NAND2_X1 U25_nand (.A1(t2),  .A2(t12), .ZN(t25));
  NOR2_X1  U26_nor  (.A1(t14), .A2(t13), .ZN(t26));
  NAND2_X1 U27_nand (.A1(x1),  .A2(t17), .ZN(t27));
  NOR2_X1  U28_nor  (.A1(t6),  .A2(x2),  .ZN(t28));
  NOR2_X1  U29_nor  (.A1(t13), .A2(x3),  .ZN(t29));
  NAND2_X1 U30_nand (.A1(t20), .A2(t7),  .ZN(t30));
  NAND2_X1 U31_nand (.A1(t22), .A2(t23), .ZN(t31));
  NOR2_X1  U32_nor  (.A1(t22), .A2(t26), .ZN(t32));
  NOR2_X1  U33_nor  (.A1(t10), .A2(t27), .ZN(t33));
  NOR2_X1  U34_nor  (.A1(t26), .A2(t15), .ZN(t34));
  NAND2_X1 U35_nand (.A1(t28), .A2(t29), .ZN(t35));
  NOR2_X1  U36_nor  (.A1(t21), .A2(t24), .ZN(t36));
  NAND2_X1 U37_nand (.A1(t30), .A2(t25), .ZN(t37));
  NOR2_X1  U38_nor  (.A1(t33), .A2(t34), .ZN(t38));
  NOR2_X1  U39_nor  (.A1(t32), .A2(t36), .ZN(t39));
  NAND2_X1 U40_nand (.A1(t31), .A2(t35), .ZN(t40));

  assign f0 = t38;
  assign f1 = t37;
  assign f2 = t39;
  assign f3 = t40;

endmodule