module sbox_Piccolo (
    input  wire x0, x1, x2, x3,
    output wire f0, f1, f2, f3
);
    wire t0, t1, t2, t3, t4, t5, t6, t7;

    wire nx0, nx1, nx2, nx3;
    wire nt0, nt2, nt6;

    INV_X1 u_inv_x0 (.A(x0), .ZN(nx0));
    INV_X1 u_inv_x1 (.A(x1), .ZN(nx1));
    INV_X1 u_inv_x2 (.A(x2), .ZN(nx2));
    INV_X1 u_inv_x3 (.A(x3), .ZN(nx3)); 
    OR2_X1   u_t0 (.A1(x2), .A2(x3), .ZN(t0));
    INV_X1   u_inv_t0 (.A(t0), .ZN(nt0));
    OAI22_X1 u_t1 (.A1(x0), .A2(t0), .B1(nx0), .B2(nt0), .ZN(t1));
    NOR2_X1  u_t2 (.A1(x1), .A2(t1), .ZN(t2));
    INV_X1   u_inv_t2 (.A(t2), .ZN(nt2));
    OR2_X1   u_t3 (.A1(x1), .A2(x2), .ZN(t3));
    OAI22_X1 u_t4 (.A1(x2), .A2(t2), .B1(nx2), .B2(nt2), .ZN(t4));
    wire nt3;
    INV_X1   u_inv_t3 (.A(t3), .ZN(nt3));
    OAI22_X1 u_t5 (.A1(x3), .A2(t3), .B1(nx3), .B2(nt3), .ZN(t5));
    OR2_X1   u_t6 (.A1(t1), .A2(t5), .ZN(t6));
    INV_X1   u_inv_t6 (.A(t6), .ZN(nt6));
    OAI22_X1 u_t7 (.A1(x1), .A2(t6), .B1(nx1), .B2(nt6), .ZN(t7));

    assign f0 = t7; 
    assign f1 = t4; 
    assign f2 = t5; 
    assign f3 = t1; 

endmodule