module sbox_KECCAK (
    input  wire x0, x1, x2, x3, x4,
    output wire f0, f1, f2, f3, f4
);

    wire w_t0, w_t1, w_t2, w_t3, w_t4, w_t5, w_t6, w_t7, w_t8, w_t9, w_t10, w_t11, w_t12;
    wire nx_2, nx_4, nx_1, nx_0, nx_3;
    wire nt_3, nt_6, nt_5, nt_9, nt_11;

    INV_X1 u_inv_x0 (.A(x0), .ZN(nx_0));
    INV_X1 u_inv_x1 (.A(x1), .ZN(nx_1));
    INV_X1 u_inv_x2 (.A(x2), .ZN(nx_2));
    INV_X1 u_inv_x3 (.A(x3), .ZN(nx_3));
    INV_X1 u_inv_x4 (.A(x4), .ZN(nx_4));

    INV_X1   u_t0 (.A(x2), .ZN(w_t0));
    INV_X1   u_t1 (.A(x4), .ZN(w_t1));
    INV_X1   u_t2 (.A(x1), .ZN(w_t2));
    OR2_X1   u_t3 (.A1(x3), .A2(w_t1), .ZN(w_t3));
    INV_X1   u_nt3 (.A(w_t3), .ZN(nt_3));
    OAI22_X1 u_t4 (.A1(x2), .A2(w_t3), .B1(nx_2), .B2(nt_3), .ZN(w_t4));
    NAND2_X1 u_t5 (.A1(x3), .A2(w_t0), .ZN(w_t5));
    INV_X1   u_nt5 (.A(w_t5), .ZN(nt_5));
    OR2_X1   u_t6 (.A1(x0), .A2(w_t2), .ZN(w_t6));
    INV_X1   u_nt6 (.A(w_t6), .ZN(nt_6));
    OAI22_X1 u_t7 (.A1(x4), .A2(w_t6), .B1(nx_4), .B2(nt_6), .ZN(w_t7));
    OAI22_X1 u_t8 (.A1(x1), .A2(w_t5), .B1(nx_1), .B2(nt_5), .ZN(w_t8));
    NAND2_X1 u_t9 (.A1(x2), .A2(w_t2), .ZN(w_t9));
    INV_X1   u_nt9 (.A(w_t9), .ZN(nt_9));
    OAI22_X1 u_t10 (.A1(x0), .A2(w_t9), .B1(nx_0), .B2(nt_9), .ZN(w_t10));
    NAND2_X1 u_t11 (.A1(x0), .A2(w_t1), .ZN(w_t11));
    INV_X1   u_nt11 (.A(w_t11), .ZN(nt_11));
    OAI22_X1 u_t12 (.A1(x3), .A2(w_t11), .B1(nx_3), .B2(nt_11), .ZN(w_t12));

    assign f0 = w_t10;
    assign f1 = w_t8;
    assign f2 = w_t4;
    assign f3 = w_t12;
    assign f4 = w_t7;

endmodule