module sbox_Present (
  input  wire x0, x1, x2, x3,
  output wire f0, f1, f2, f3
);

  wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9;
  wire t10, t11, t12, t13, t14, t15, t16, t17, t18, t19;
  wire t20, t21, t22, t23, t24, t25, t26, t27, t28, t29;
  wire t30, t31, t32, t33, t34, t35, t36, t37, t38, t39;

  NAND2_X1 U0_nand  (.A1(x3),  .A2(x0),  .ZN(t0));
  NOR2_X1  U1_nor   (.A1(x3),  .A2(x0),  .ZN(t1));
  INV_X1   U2_inv   (.A(x1),             .ZN(t2));
  NOR2_X1  U3_nor   (.A1(t2),  .A2(x2),  .ZN(t3));
  NOR2_X1  U4_nor   (.A1(x2),  .A2(x0),  .ZN(t4));
  NAND2_X1 U5_nand  (.A1(t3),  .A2(t0),  .ZN(t5));
  NOR2_X1  U6_nor   (.A1(t5),  .A2(t1),  .ZN(t6));
  INV_X1   U7_inv   (.A(t0),             .ZN(t7));
  NOR2_X1  U8_nor   (.A1(t2),  .A2(t1),  .ZN(t8));
  NAND2_X1 U9_nand  (.A1(t2),  .A2(x2),  .ZN(t9));
  
  INV_X1   U10_inv  (.A(t8),             .ZN(t10));
  NOR2_X1  U11_nor  (.A1(t7),  .A2(t1),  .ZN(t11));
  NOR2_X1  U12_nor  (.A1(t11), .A2(t3),  .ZN(t12));
  NOR2_X1  U13_nor  (.A1(t7),  .A2(t4),  .ZN(t13));
  NAND2_X1 U14_nand (.A1(t13), .A2(t10), .ZN(t14));
  NAND2_X1 U15_nand (.A1(t9),  .A2(t7),  .ZN(t15));
  NAND2_X1 U16_nand (.A1(t15), .A2(t14), .ZN(t16));
  NOR2_X1  U17_nor  (.A1(t12), .A2(t6),  .ZN(t17));
  NOR2_X1  U18_nor  (.A1(t7),  .A2(t3),  .ZN(t18));
  NOR2_X1  U19_nor  (.A1(t4),  .A2(t1),  .ZN(t19));
  
  NAND2_X1 U20_nand (.A1(t9),  .A2(x0),  .ZN(t20));
  INV_X1   U21_inv  (.A(x2),             .ZN(t21));
  NOR2_X1  U22_nor  (.A1(t0),  .A2(x1),  .ZN(t22));
  NOR2_X1  U23_nor  (.A1(t9),  .A2(x3),  .ZN(t23));
  NOR2_X1  U24_nor  (.A1(t21), .A2(x1),  .ZN(t24));
  NAND2_X1 U25_nand (.A1(x3),  .A2(x1),  .ZN(t25));
  INV_X1   U26_inv  (.A(x3),             .ZN(t26));
  NOR2_X1  U27_nor  (.A1(x3),  .A2(x1),  .ZN(t27));
  NAND2_X1 U28_nand (.A1(t21), .A2(x0),  .ZN(t28));
  NOR2_X1  U29_nor  (.A1(t26), .A2(x0),  .ZN(t29));
  
  NOR2_X1  U30_nor  (.A1(t28), .A2(t27), .ZN(t30));
  NOR2_X1  U31_nor  (.A1(t29), .A2(t24), .ZN(t31));
  NOR2_X1  U32_nor  (.A1(t22), .A2(t20), .ZN(t32));
  INV_X1   U33_inv  (.A(t4),             .ZN(t33));
  NOR2_X1  U34_nor  (.A1(t31), .A2(t19), .ZN(t34));
  NOR2_X1  U35_nor  (.A1(t30), .A2(t23), .ZN(t35));
  NOR2_X1  U36_nor  (.A1(t34), .A2(t32), .ZN(t36));
  NAND2_X1 U37_nand (.A1(t33), .A2(t25), .ZN(t37));
  NAND2_X1 U38_nand (.A1(t37), .A2(t18), .ZN(t38));
  NAND2_X1 U39_nand (.A1(t38), .A2(t35), .ZN(t39));

  assign f0 = t36; 
  assign f1 = t39; 
  assign f2 = t16; 
  assign f3 = t17; 

endmodule