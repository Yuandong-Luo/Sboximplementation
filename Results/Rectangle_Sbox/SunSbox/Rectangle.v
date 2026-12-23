module sbox_Rectangle (
  input  wire x0, x1, x2, x3,
  output wire f0, f1, f2, f3
);

  wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9;
  wire t10, t11, t12, t13, t14, t15, t16, t17, t18, t19;
  wire t20, t21, t22, t23, t24, t25, t26, t27, t28, t29;
  wire t30, t31, t32, t33, t34, t35, t36, t37, t38, t39;
  wire t40, t41, t42, t43, t44, t45, t46, t47, t48, t49;
  wire t50, t51, t52;

  INV_X1   U0_inv   (.A(x1), .ZN(t0));
  INV_X1   U1_inv   (.A(x2), .ZN(t1));
  NAND2_X1 U2_nand  (.A1(t0), .A2(x3), .ZN(t2));
  NAND2_X1 U3_nand  (.A1(t0), .A2(x3), .ZN(t3));
  NOR2_X1  U4_nor   (.A1(x0), .A2(x1), .ZN(t4));
  NOR2_X1  U5_nor   (.A1(t0), .A2(x3), .ZN(t5));
  NAND2_X1 U6_nand  (.A1(t1), .A2(x3), .ZN(t6));
  NAND2_X1 U7_nand  (.A1(x1), .A2(x2), .ZN(t7));
  NAND2_X1 U8_nand  (.A1(t0), .A2(x0), .ZN(t8));
  NOR2_X1  U9_nor   (.A1(x2), .A2(x0), .ZN(t9));
  NAND2_X1 U10_nand (.A1(x2), .A2(x3), .ZN(t10));
  NOR2_X1  U13_nor  (.A1(x3), .A2(x0), .ZN(t13));
  NOR2_X1  U14_nor  (.A1(x3), .A2(t0), .ZN(t14));
  NOR2_X1  U16_nor  (.A1(t0), .A2(x0), .ZN(t16));
  NAND2_X1 U17_nand (.A1(t1), .A2(x3), .ZN(t17));
  NAND2_X1 U20_nand (.A1(x3), .A2(t0), .ZN(t20));
  NOR2_X1  U21_nor  (.A1(x2), .A2(x0), .ZN(t21));

  INV_X1   U11_inv  (.A(t1),  .ZN(t11));
  INV_X1   U12_inv  (.A(t8),  .ZN(t12));
  INV_X1   U15_inv  (.A(t1),  .ZN(t15));
  INV_X1   U18_inv  (.A(t9),  .ZN(t18));
  INV_X1   U19_inv  (.A(t5),  .ZN(t19));
  INV_X1   U22_inv  (.A(t13), .ZN(t22));

  NOR2_X1  U23_nor  (.A1(t4),  .A2(t6),  .ZN(t23));
  NAND2_X1 U24_nand (.A1(t8),  .A2(t18), .ZN(t24));
  NAND2_X1 U25_nand (.A1(t8),  .A2(t10), .ZN(t25));
  NAND2_X1 U26_nand (.A1(t2),  .A2(t22), .ZN(t26));
  NAND2_X1 U27_nand (.A1(t11), .A2(t19), .ZN(t27));
  NAND2_X1 U28_nand (.A1(t7),  .A2(t14), .ZN(t28));
  NAND2_X1 U29_nand (.A1(t3),  .A2(x0),  .ZN(t29));
  NOR2_X1  U30_nor  (.A1(t8),  .A2(t10), .ZN(t30));
  NOR2_X1  U31_nor  (.A1(t15), .A2(t13), .ZN(t31));
  NOR2_X1  U32_nor  (.A1(t12), .A2(t16), .ZN(t32));
  NOR2_X1  U33_nor  (.A1(t1),  .A2(t5),  .ZN(t33));
  NOR2_X1  U34_nor  (.A1(t16), .A2(t13), .ZN(t34));
  NOR2_X1  U36_nor  (.A1(x0),  .A2(t21), .ZN(t36));
  NAND2_X1 U37_nand (.A1(t19), .A2(t20), .ZN(t37));

  INV_X1   U35_inv  (.A(t26), .ZN(t35));
  INV_X1   U38_inv  (.A(t28), .ZN(t38));
  INV_X1   U39_inv  (.A(t37), .ZN(t39));
  NAND2_X1 U40_nand (.A1(t23), .A2(t24), .ZN(t40));

  NOR2_X1  U41_nor  (.A1(t25), .A2(t38), .ZN(t41));
  NAND2_X1 U42_nand (.A1(t31), .A2(t35), .ZN(t42));
  NOR2_X1  U43_nor  (.A1(t27), .A2(t34), .ZN(t43));
  NOR2_X1  U44_nor  (.A1(t36), .A2(t39), .ZN(t44));
  NAND2_X1 U45_nand (.A1(t29), .A2(t33), .ZN(t45));
  NAND2_X1 U46_nand (.A1(t32), .A2(t17), .ZN(t46));

  NAND2_X1 U47_nand (.A1(t40), .A2(t46), .ZN(t47));
  NAND2_X1 U49_nand (.A1(t42), .A2(t45), .ZN(t49));
  NOR2_X1  U50_nor  (.A1(t30), .A2(t41), .ZN(t50));
  NOR2_X1  U51_nor  (.A1(t43), .A2(t44), .ZN(t51));

  INV_X1   U48_inv  (.A(t47), .ZN(t48));
  INV_X1   U52_inv  (.A(t50), .ZN(t52));

  assign f0 = t49;
  assign f1 = t52;
  assign f2 = t51; 
  assign f3 = t48; 

endmodule