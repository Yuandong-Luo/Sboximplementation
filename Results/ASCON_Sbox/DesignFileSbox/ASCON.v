module sbox_ASCON (
  input  wire X_0, X_1, X_2, X_3, X_4,
  output wire Y_0, Y_1, Y_2, Y_3, Y_4
);

  wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9;
  wire t10, t11, t12, t13, t14, t15, t16, t17, t18, t19;
  wire t20, t21;

  XOR2_X1  U_T0  (.A(X_0), .B(X_4), .Z(t0));
  XOR2_X1  U_T1  (.A(X_2), .B(X_1), .Z(t1));
  XOR2_X1  U_T2  (.A(X_4), .B(X_3), .Z(t2));
  INV_X1   U_T4  (.A(X_1), .ZN(t4));
  INV_X1   U_T6  (.A(X_3), .ZN(t6));

  INV_X1   U_T3  (.A(t0), .ZN(t3));
  INV_X1   U_T5  (.A(t1), .ZN(t5));
  INV_X1   U_T7  (.A(t2), .ZN(t7));
  AND2_X1  U_T9  (.A1(t4), .A2(t1), .ZN(t9));
  AND2_X1  U_T11 (.A1(t6), .A2(t2), .ZN(t11));

  AND2_X1  U_T8  (.A1(t3), .A2(X_1), .ZN(t8));
  AND2_X1  U_T10 (.A1(t5), .A2(X_3), .ZN(t10));
  AND2_X1  U_T12 (.A1(t7), .A2(t0), .ZN(t12));
  XOR2_X1  U_T13 (.A(t0), .B(t9), .Z(t13));
  XOR2_X1  U_T15 (.A(t1), .B(t11), .Z(t15));

  XOR2_X1  U_T14 (.A(X_1), .B(t10), .Z(t14));
  XOR2_X1  U_T16 (.A(X_3), .B(t12), .Z(t16));
  XOR2_X1  U_T17 (.A(t2), .B(t8), .Z(t17));
  INV_X1   U_T21 (.A(t15), .ZN(t21));

  XOR2_X1  U_T18 (.A(t14), .B(t13), .Z(t18));
  XOR2_X1  U_T19 (.A(t16), .B(t15), .Z(t19));
  XOR2_X1  U_T20 (.A(t13), .B(t17), .Z(t20));

  assign Y_0 = t20;
  assign Y_1 = t18;
  assign Y_2 = t21;
  assign Y_3 = t19;
  assign Y_4 = t17;

endmodule