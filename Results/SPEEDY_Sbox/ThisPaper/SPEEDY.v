module sbox_SPEEDY (
  input  wire x0, x1, x2, x3, x4, x5,
  output wire f0, f1, f2, f3, f4, f5
);

  wire t0,  t1,  t2,  t3,  t4,  t5,  t6,  t7,  t8,  t9;
  wire t10, t11, t12, t13, t14, t15, t16, t17, t18, t19;
  wire t20, t21, t22, t23, t24, t25, t26, t27, t28, t29;
  wire t30, t31, t32, t33, t34, t35, t36, t37, t38, t39;
  wire t40, t41, t42, t43, t44, t45, t46, t47, t48, t49;
  wire t50, t51, t52, t53, t54;

  
  INV_X1   U0_inv   (.A(x2),             .ZN(t0));
  NAND2_X1 U1_nand  (.A1(x3),  .A2(x0),  .ZN(t1));
  NOR2_X1  U2_nor   (.A1(x2),  .A2(x1),  .ZN(t2));
  NOR2_X1  U3_nor   (.A1(x4),  .A2(x0),  .ZN(t3));
  NOR2_X1  U4_nor   (.A1(x4),  .A2(x1),  .ZN(t4));
  NOR2_X1  U5_nor   (.A1(x4),  .A2(x2),  .ZN(t5));
  NOR2_X1  U6_nor   (.A1(x5),  .A2(x0),  .ZN(t6));
  NOR2_X1  U7_nor   (.A1(x5),  .A2(x1),  .ZN(t7));
  NAND2_X1 U8_nand  (.A1(t4),  .A2(t1),  .ZN(t8));
  NAND2_X1 U9_nand  (.A1(t7),  .A2(t1),  .ZN(t9));
  NOR2_X1  U10_nor  (.A1(t6),  .A2(t0),  .ZN(t10));
  NOR2_X1  U11_nor  (.A1(t6),  .A2(t3),  .ZN(t11));
  NAND2_X1 U12_nand (.A1(t8),  .A2(t2),  .ZN(t12));
  NAND2_X1 U13_nand (.A1(t8),  .A2(t5),  .ZN(t13));
  NAND2_X1 U14_nand (.A1(t10), .A2(t9),  .ZN(t14));
  NAND2_X1 U15_nand (.A1(t11), .A2(t1),  .ZN(t15));
  NAND2_X1 U16_nand (.A1(t14), .A2(t12), .ZN(t16));
  NAND2_X1 U17_nand (.A1(t15), .A2(t13), .ZN(t17));
  NOR2_X1  U18_nor  (.A1(t0),  .A2(x4),  .ZN(t18));
  NAND2_X1 U19_nand (.A1(x3),  .A2(x1),  .ZN(t19));
  INV_X1   U20_inv  (.A(x0),             .ZN(t20));
  NOR2_X1  U21_nor  (.A1(x5),  .A2(x2),  .ZN(t21));
  NAND2_X1 U22_nand (.A1(t20), .A2(x4),  .ZN(t22));
  NOR2_X1  U23_nor  (.A1(t0),  .A2(x3),  .ZN(t23));
  NOR2_X1  U24_nor  (.A1(t21), .A2(t18), .ZN(t24));
  NAND2_X1 U25_nand (.A1(t20), .A2(t19), .ZN(t25));
  INV_X1   U26_inv  (.A(t21),            .ZN(t26));
  NAND2_X1 U27_nand (.A1(t19), .A2(x0),  .ZN(t27));
  NOR2_X1  U28_nor  (.A1(t25), .A2(t23), .ZN(t28));
  NOR2_X1  U29_nor  (.A1(t24), .A2(t20), .ZN(t29));
  NOR2_X1  U30_nor  (.A1(t5),  .A2(x3),  .ZN(t30));
  NAND2_X1 U31_nand (.A1(t26), .A2(t1),  .ZN(t31));
  NAND2_X1 U32_nand (.A1(t30), .A2(t22), .ZN(t32));
  NAND2_X1 U33_nand (.A1(t31), .A2(t27), .ZN(t33));
  NAND2_X1 U34_nand (.A1(t33), .A2(t32), .ZN(t34));
  NOR2_X1  U35_nor  (.A1(t29), .A2(t28), .ZN(t35));
  INV_X1   U36_inv  (.A(x1),             .ZN(t36));
  NOR2_X1  U37_nor  (.A1(t36), .A2(x3),  .ZN(t37));
  NAND2_X1 U38_nand (.A1(x4),  .A2(x3),  .ZN(t38));
  NOR2_X1  U39_nor  (.A1(x5),  .A2(x3),  .ZN(t39));
  NOR2_X1  U40_nor  (.A1(t39), .A2(x5),  .ZN(t40));
  NAND2_X1 U41_nand (.A1(t37), .A2(t11), .ZN(t41));
  NOR2_X1  U42_nor  (.A1(t38), .A2(t2),  .ZN(t42));
  NOR2_X1  U43_nor  (.A1(t42), .A2(t40), .ZN(t43));
  NAND2_X1 U44_nand (.A1(t43), .A2(t41), .ZN(t44));
  NAND2_X1 U45_nand (.A1(x5),  .A2(x2),  .ZN(t45));
  NOR2_X1  U46_nor  (.A1(t38), .A2(x5),  .ZN(t46));
  NAND2_X1 U47_nand (.A1(t45), .A2(x3),  .ZN(t47));
  NAND2_X1 U48_nand (.A1(t20), .A2(x1),  .ZN(t48));
  NOR2_X1  U49_nor  (.A1(t47), .A2(t46), .ZN(t49));
  INV_X1   U50_inv  (.A(t49),            .ZN(t50));
  NOR2_X1  U51_nor  (.A1(t45), .A2(t20), .ZN(t51));
  NOR2_X1  U52_nor  (.A1(t48), .A2(x3),  .ZN(t52));
  NOR2_X1  U53_nor  (.A1(t52), .A2(t51), .ZN(t53));
  NAND2_X1 U54_nand (.A1(t53), .A2(t50), .ZN(t54));

  assign f0 = t44;
  assign f1 = t54;
  assign f2 = t34;
  assign f3 = t35;
  assign f4 = t17;
  assign f5 = t16;

endmodule