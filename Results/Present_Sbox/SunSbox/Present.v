module sbox_Present (
  input  wire x0, x1, x2, x3,
  output wire f0, f1, f2, f3
);

  wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9;
  wire t10, t11, t12, t13, t14, t15, t16, t17, t18, t19;
  wire t20, t21, t22, t23, t24, t25, t26, t27, t28, t29;
  wire t30, t31, t32, t33, t34, t35, t36, t37, t38, t39;
  wire t40, t41, t42, t43, t44, t45, t46, t47, t48;

  INV_X1   U0_inv   (.A(x1),             .ZN(t0));
  NOR2_X1  U1_nor   (.A1(x2),  .A2(x3),  .ZN(t1));
  INV_X1   U2_inv   (.A(t1),             .ZN(t2));
  NOR2_X1  U3_nor   (.A1(x0),  .A2(x2),  .ZN(t3));
  NAND2_X1 U4_nand  (.A1(x0),  .A2(x3),  .ZN(t4));
  NOR2_X1  U5_nor   (.A1(t0),  .A2(x3),  .ZN(t5));
  NOR2_X1  U6_nor   (.A1(t0),  .A2(x2),  .ZN(t6));
  INV_X1   U7_inv   (.A(t3),             .ZN(t7));
  NOR2_X1  U8_nor   (.A1(x0),  .A2(x3),  .ZN(t8));
  NAND2_X1 U9_nand  (.A1(x2),  .A2(x3),  .ZN(t9));

  INV_X1   U10_inv  (.A(t4),             .ZN(t10));
  NAND2_X1 U11_nand (.A1(t0),  .A2(x3),  .ZN(t11));
  NOR2_X1  U12_nor  (.A1(t0),  .A2(x1),  .ZN(t12));
  NAND2_X1 U13_nand (.A1(x0),  .A2(x1),  .ZN(t13));
  INV_X1   U14_inv  (.A(t11),            .ZN(t14));
  NOR2_X1  U15_nor  (.A1(x0),  .A2(t0),  .ZN(t15));
  NAND2_X1 U16_nand (.A1(x1),  .A2(x3),  .ZN(t16));
  INV_X1   U17_inv  (.A(t15),            .ZN(t17));
  NOR2_X1  U18_nor  (.A1(t1),  .A2(t8),  .ZN(t18));
  NAND2_X1 U19_nand (.A1(t3),  .A2(t5),  .ZN(t19));

  NAND2_X1 U20_nand (.A1(t6),  .A2(t10), .ZN(t20));
  NOR2_X1  U21_nor  (.A1(t3),  .A2(t6),  .ZN(t21));
  NAND2_X1 U22_nand (.A1(t4),  .A2(t16), .ZN(t22));
  NAND2_X1 U23_nand (.A1(t7),  .A2(t17), .ZN(t23));
  NAND2_X1 U24_nand (.A1(t7),  .A2(t13), .ZN(t24));
  NOR2_X1  U25_nor  (.A1(t8),  .A2(t6),  .ZN(t25));
  NAND2_X1 U26_nand (.A1(t9),  .A2(t15), .ZN(t26));
  NAND2_X1 U27_nand (.A1(x2),  .A2(t14), .ZN(t27));
  NOR2_X1  U28_nor  (.A1(t12), .A2(t1),  .ZN(t28));
  NAND2_X1 U29_nand (.A1(t13), .A2(t7),  .ZN(t29));

  NOR2_X1  U30_nor  (.A1(t9),  .A2(t11), .ZN(t30));
  NAND2_X1 U31_nand (.A1(t13), .A2(t2),  .ZN(t31));
  NOR2_X1  U32_nor  (.A1(t4),  .A2(t30), .ZN(t32));
  NAND2_X1 U33_nand (.A1(t21), .A2(t31), .ZN(t33));
  NAND2_X1 U34_nand (.A1(t19), .A2(t20), .ZN(t34));
  NAND2_X1 U35_nand (.A1(t26), .A2(t27), .ZN(t35));
  INV_X1   U36_inv  (.A(t33),            .ZN(t36));
  NAND2_X1 U37_nand (.A1(t28), .A2(t29), .ZN(t37));
  INV_X1   U38_inv  (.A(t37),            .ZN(t38));
  INV_X1   U39_inv  (.A(t32),            .ZN(t39));

  NOR2_X1  U40_nor  (.A1(t18), .A2(t23), .ZN(t40));
  NOR2_X1  U41_nor  (.A1(t22), .A2(t24), .ZN(t41));
  NAND2_X1 U42_nand (.A1(t25), .A2(t4),  .ZN(t42));
  INV_X1   U43_inv  (.A(t41),            .ZN(t43));
  INV_X1   U44_inv  (.A(t34),            .ZN(t44));
  NAND2_X1 U45_nand (.A1(t42), .A2(t44), .ZN(t45));
  NOR2_X1  U46_nor  (.A1(t36), .A2(t35), .ZN(t46));
  NOR2_X1  U47_nor  (.A1(t38), .A2(t40), .ZN(t47));
  NAND2_X1 U48_nand (.A1(t39), .A2(t43), .ZN(t48));

  assign f0 = t47;  
  assign f1 = t46;  
  assign f2 = t48;  
  assign f3 = t45;  

endmodule