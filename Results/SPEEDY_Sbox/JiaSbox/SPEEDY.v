module sbox_SPEEDY(
  input  wire x0, x1, x2, x3, x4, x5,
  output wire f0, f1, f2, f3, f4, f5
);

  wire w_f0_nb0, w_f0_nand1, w_f0_and2, w_f0_and3, w_f0_and4, sp_f0_204;
  wire w_f0_nand5, w_f0_and6, w_f0_and7, sp_f0_296;
  wire w_f0_nand8, w_f0_and9, w_f0_and10, w_f0_and11, sp_f0_349;
  wire rm_f0_8, w_f0_x12, w_f0_x13, w_f0_x14;

  INV_X1   u_f0_inv0   (.A(x3),             .ZN(w_f0_nb0));
  NAND2_X1 u_f0_nand1  (.A1(x4), .A2(x5),   .ZN(w_f0_nand1));
  AND2_X1  u_f0_and2   (.A1(x0), .A2(x1),   .ZN(w_f0_and2));
  AND2_X1  u_f0_and3   (.A1(w_f0_and2), .A2(w_f0_nb0), .ZN(w_f0_and3));
  AND2_X1  u_f0_and4   (.A1(w_f0_and3), .A2(w_f0_nand1), .ZN(w_f0_and4));
  assign sp_f0_204 = w_f0_and4;

  NAND2_X1 u_f0_nand5  (.A1(x2), .A2(x4),   .ZN(w_f0_nand5));
  AND2_X1  u_f0_and6   (.A1(x3), .A2(x5),   .ZN(w_f0_and6));
  AND2_X1  u_f0_and7   (.A1(w_f0_and6), .A2(w_f0_nand5), .ZN(w_f0_and7));
  assign sp_f0_296 = w_f0_and7;

  NAND2_X1 u_f0_nand8  (.A1(x2), .A2(x3),   .ZN(w_f0_nand8));
  AND2_X1  u_f0_and9   (.A1(x1), .A2(x4),   .ZN(w_f0_and9));
  AND2_X1  u_f0_and10  (.A1(w_f0_and9), .A2(x5), .ZN(w_f0_and10));
  AND2_X1  u_f0_and11  (.A1(w_f0_and10), .A2(w_f0_nand8), .ZN(w_f0_and11));
  assign sp_f0_349 = w_f0_and11;

  assign rm_f0_8 = x3;

  XOR2_X1  u_f0_xor12  (.A(sp_f0_204), .B(sp_f0_296), .Z(w_f0_x12));
  XOR2_X1  u_f0_xor13  (.A(sp_f0_349), .B(rm_f0_8),   .Z(w_f0_x13));
  XOR2_X1  u_f0_xor14  (.A(w_f0_x12),  .B(w_f0_x13),  .Z(w_f0_x14));
  assign f0 = w_f0_x14;

  wire w_f1_nb0, w_f1_and1, w_f1_and2, sp_f1_32;
  wire w_f1_nb3, w_f1_nand4, w_f1_and5, sp_f1_52;
  wire w_f1_m6, w_f1_m7, rm_f1_11;
  wire w_f1_x8, w_f1_x9;

  INV_X1   u_f1_inv0   (.A(x5),             .ZN(w_f1_nb0));
  AND2_X1  u_f1_and1   (.A1(x0), .A2(x2),   .ZN(w_f1_and1));
  AND2_X1  u_f1_and2   (.A1(w_f1_and1), .A2(w_f1_nb0), .ZN(w_f1_and2));
  assign sp_f1_32 = w_f1_and2;

  INV_X1   u_f1_inv3   (.A(x2),             .ZN(w_f1_nb3));
  NAND2_X1 u_f1_nand4  (.A1(x3), .A2(x5),   .ZN(w_f1_nand4));
  AND2_X1  u_f1_and5   (.A1(w_f1_nb3), .A2(w_f1_nand4), .ZN(w_f1_and5));
  assign sp_f1_52 = w_f1_and5;

  AND2_X1  u_f1_and6   (.A1(x1), .A2(x3),   .ZN(w_f1_m6));
  AND2_X1  u_f1_and7   (.A1(x0), .A2(w_f1_m6), .ZN(w_f1_m7));
  assign rm_f1_11 = w_f1_m7;

  XOR2_X1  u_f1_xor8   (.A(sp_f1_32), .B(sp_f1_52), .Z(w_f1_x8));
  XOR2_X1  u_f1_xor9   (.A(w_f1_x8),  .B(rm_f1_11), .Z(w_f1_x9));
  assign f1 = w_f1_x9;

  wire w_f2_nb0, w_f2_and1, sp_f2_2, rm_f2_4, w_f2_x2;

  INV_X1   u_f2_inv0   (.A(x2),             .ZN(w_f2_nb0));
  AND2_X1  u_f2_and1   (.A1(x0), .A2(w_f2_nb0), .ZN(w_f2_and1));
  assign sp_f2_2 = w_f2_and1;
  assign rm_f2_4 = x2;

  XOR2_X1  u_f2_xor2   (.A(sp_f2_2),  .B(rm_f2_4),  .Z(w_f2_x2));
  assign f2 = w_f2_x2;

  wire w_f3_nb0, w_f3_and1, w_f3_and2, sp_f3_9;
  wire w_f3_nb3, w_f3_and4, w_f3_and5, sp_f3_32;
  wire w_f3_nb6, w_f3_and7, w_f3_and8, sp_f3_60;
  wire w_f3_m9, w_f3_m10, rm_f3_21;
  wire w_f3_x11, w_f3_x12, w_f3_x13;

  INV_X1   u_f3_inv0   (.A(x0),             .ZN(w_f3_nb0));
  AND2_X1  u_f3_and1   (.A1(x1), .A2(x3),   .ZN(w_f3_and1));
  AND2_X1  u_f3_and2   (.A1(w_f3_and1), .A2(w_f3_nb0), .ZN(w_f3_and2));
  assign sp_f3_9 = w_f3_and2;

  INV_X1   u_f3_inv3   (.A(x3),             .ZN(w_f3_nb3));
  AND2_X1  u_f3_and4   (.A1(x2), .A2(w_f3_nb0), .ZN(w_f3_and4));
  AND2_X1  u_f3_and5   (.A1(w_f3_and4), .A2(w_f3_nb3), .ZN(w_f3_and5));
  assign sp_f3_32 = w_f3_and5;

  INV_X1   u_f3_inv6   (.A(x2),             .ZN(w_f3_nb6));
  AND2_X1  u_f3_and7   (.A1(x0), .A2(x5),   .ZN(w_f3_and7));
  AND2_X1  u_f3_and8   (.A1(w_f3_and7), .A2(w_f3_nb6), .ZN(w_f3_and8));
  assign sp_f3_60 = w_f3_and8;

  AND2_X1  u_f3_and9   (.A1(x2), .A2(x4),   .ZN(w_f3_m9));
  AND2_X1  u_f3_and10  (.A1(x0), .A2(w_f3_m9), .ZN(w_f3_m10));
  assign rm_f3_21 = w_f3_m10;

  XOR2_X1  u_f3_xor11  (.A(sp_f3_9),  .B(sp_f3_32), .Z(w_f3_x11));
  XOR2_X1  u_f3_xor12  (.A(sp_f3_60), .B(rm_f3_21), .Z(w_f3_x12));
  XOR2_X1  u_f3_xor13  (.A(w_f3_x11), .B(w_f3_x12), .Z(w_f3_x13));
  assign f3 = w_f3_x13;

  wire w_f4_nb0, w_f4_nb1, w_f4_nb2, w_f4_and3, w_f4_and4, w_f4_and5, sp_f4_96;
  wire w_f4_nand6, w_f4_and7, sp_f4_124;
  wire w_f4_nand8, w_f4_and9, w_f4_and10, sp_f4_168;
  wire w_f4_nb11, w_f4_and12, w_f4_and13, sp_f4_195;
  wire w_f4_x14, w_f4_x15, w_f4_x16;

  INV_X1   u_f4_inv0   (.A(x0),             .ZN(w_f4_nb0));
  INV_X1   u_f4_inv1   (.A(x2),             .ZN(w_f4_nb1));
  INV_X1   u_f4_inv2   (.A(x4),             .ZN(w_f4_nb2));
  AND2_X1  u_f4_and3   (.A1(w_f4_nb0), .A2(w_f4_nb1), .ZN(w_f4_and3));
  AND2_X1  u_f4_and4   (.A1(x1), .A2(w_f4_nb2), .ZN(w_f4_and4));
  AND2_X1  u_f4_and5   (.A1(w_f4_and3), .A2(w_f4_and4), .ZN(w_f4_and5));
  assign sp_f4_96 = w_f4_and5;

  NAND2_X1 u_f4_nand6  (.A1(x0), .A2(x3),   .ZN(w_f4_nand6));
  AND2_X1  u_f4_and7   (.A1(x4), .A2(w_f4_nand6), .ZN(w_f4_and7));
  assign sp_f4_124 = w_f4_and7;

  NAND2_X1 u_f4_nand8  (.A1(x2), .A2(x3),   .ZN(w_f4_nand8));
  AND2_X1  u_f4_and9   (.A1(x0), .A2(w_f4_nb2), .ZN(w_f4_and9));
  AND2_X1  u_f4_and10  (.A1(w_f4_nand8), .A2(w_f4_and9), .ZN(w_f4_and10));
  assign sp_f4_168 = w_f4_and10;

  INV_X1   u_f4_inv11  (.A(x5),             .ZN(w_f4_nb11));
  AND2_X1  u_f4_and12  (.A1(x4), .A2(w_f4_nb0), .ZN(w_f4_and12));
  AND2_X1  u_f4_and13  (.A1(w_f4_and12), .A2(w_f4_nb11), .ZN(w_f4_and13));
  assign sp_f4_195 = w_f4_and13;

  XOR2_X1  u_f4_xor14  (.A(sp_f4_96),  .B(sp_f4_124), .Z(w_f4_x14));
  XOR2_X1  u_f4_xor15  (.A(sp_f4_168), .B(sp_f4_195), .Z(w_f4_x15));
  XOR2_X1  u_f4_xor16  (.A(w_f4_x14),  .B(w_f4_x15),  .Z(w_f4_x16));
  assign f4 = w_f4_x16;

  wire w_f5_nand0, w_f5_nb1, w_f5_nb2, w_f5_and3, w_f5_and4, w_f5_and5, sp_f5_220;
  wire w_f5_nb6, w_f5_and7, w_f5_and8, w_f5_and9, sp_f5_391;
  wire w_f5_nand10, w_f5_and11, w_f5_and12, w_f5_and13, sp_f5_548;
  wire w_f5_m14, rm_f5_36;
  wire w_f5_x15, w_f5_x16, w_f5_x17;

  NAND2_X1 u_f5_nand0  (.A1(x0), .A2(x3),   .ZN(w_f5_nand0));
  INV_X1   u_f5_inv1   (.A(x1),             .ZN(w_f5_nb1));
  INV_X1   u_f5_inv2   (.A(x2),             .ZN(w_f5_nb2));
  AND2_X1  u_f5_and3   (.A1(x4), .A2(w_f5_nb1), .ZN(w_f5_and3));
  AND2_X1  u_f5_and4   (.A1(w_f5_nand0), .A2(w_f5_and3), .ZN(w_f5_and4));
  AND2_X1  u_f5_and5   (.A1(w_f5_and4), .A2(w_f5_nb2), .ZN(w_f5_and5));
  assign sp_f5_220 = w_f5_and5;

  INV_X1   u_f5_inv6   (.A(x5),             .ZN(w_f5_nb6));
  AND2_X1  u_f5_and7   (.A1(x1), .A2(x2),   .ZN(w_f5_and7));
  AND2_X1  u_f5_and8   (.A1(x0), .A2(w_f5_nb6), .ZN(w_f5_and8));
  AND2_X1  u_f5_and9   (.A1(w_f5_and7), .A2(w_f5_and8), .ZN(w_f5_and9));
  assign sp_f5_391 = w_f5_and9;

  NAND2_X1 u_f5_nand10 (.A1(x2), .A2(x5),   .ZN(w_f5_nand10));
  AND2_X1  u_f5_and11  (.A1(x0), .A2(x3),   .ZN(w_f5_and11));
  AND2_X1  u_f5_and12  (.A1(w_f5_and11), .A2(w_f5_nb1), .ZN(w_f5_and12));
  AND2_X1  u_f5_and13  (.A1(w_f5_and12), .A2(w_f5_nand10), .ZN(w_f5_and13));
  assign sp_f5_548 = w_f5_and13;

  AND2_X1  u_f5_and14  (.A1(x2), .A2(x5),   .ZN(w_f5_m14));
  assign rm_f5_36 = w_f5_m14;

  XOR2_X1  u_f5_xor15  (.A(sp_f5_220), .B(sp_f5_391), .Z(w_f5_x15));
  XOR2_X1  u_f5_xor16  (.A(sp_f5_548), .B(rm_f5_36),  .Z(w_f5_x16));
  XOR2_X1  u_f5_xor17  (.A(w_f5_x15),  .B(w_f5_x16),  .Z(w_f5_x17));
  assign f5 = w_f5_x17;

endmodule