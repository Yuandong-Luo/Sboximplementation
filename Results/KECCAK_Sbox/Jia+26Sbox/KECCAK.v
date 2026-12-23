module sbox_KECCAK(
  input  wire x0, x1, x2, x3, x4,
  output wire f0, f1, f2, f3, f4
);
  wire w_f0_nb0, w_f0_and1, w_f0_x2;
  wire w_f1_nb0, w_f1_and1, w_f1_x2;
  wire w_f2_nb0, w_f2_and1, w_f2_x2;
  wire w_f3_nb0, w_f3_and1, w_f3_x2;
  wire w_f4_nb0, w_f4_and1, w_f4_x2;

  INV_X1  U0_inv (.A(x4),  .ZN(w_f0_nb0));
  AND2_X1 U0_and (.A1(x3), .A2(w_f0_nb0), .ZN(w_f0_and1));
  XOR2_X1 U0_xor (.A(w_f0_and1), .B(x0),  .Z(w_f0_x2));
  assign f0 = w_f0_x2;

  INV_X1  U1_inv (.A(x0),  .ZN(w_f1_nb0));
  AND2_X1 U1_and (.A1(x4), .A2(w_f1_nb0), .ZN(w_f1_and1));
  XOR2_X1 U1_xor (.A(w_f1_and1), .B(x1),  .Z(w_f1_x2));
  assign f1 = w_f1_x2;

  INV_X1  U2_inv (.A(x1),  .ZN(w_f2_nb0));
  AND2_X1 U2_and (.A1(x0), .A2(w_f2_nb0), .ZN(w_f2_and1));
  XOR2_X1 U2_xor (.A(w_f2_and1), .B(x2),  .Z(w_f2_x2));
  assign f2 = w_f2_x2;

  INV_X1  U3_inv (.A(x2),  .ZN(w_f3_nb0));
  AND2_X1 U3_and (.A1(x1), .A2(w_f3_nb0), .ZN(w_f3_and1));
  XOR2_X1 U3_xor (.A(w_f3_and1), .B(x3),  .Z(w_f3_x2));
  assign f3 = w_f3_x2;

  INV_X1  U4_inv (.A(x3),  .ZN(w_f4_nb0));
  AND2_X1 U4_and (.A1(x2), .A2(w_f4_nb0), .ZN(w_f4_and1));
  XOR2_X1 U4_xor (.A(w_f4_and1), .B(x4),  .Z(w_f4_x2));
  assign f4 = w_f4_x2;
endmodule