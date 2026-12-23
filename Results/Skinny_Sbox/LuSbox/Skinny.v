module sbox_Skinny (
    input  wire x0, x1, x2, x3,
    output wire f0, f1, f2, f3
);

    wire t0, t1, t2, t3, t4, t5, t6, t7;
    
    wire nx0, nx1, nx2, nx3;
    wire nt0, nt1, nt3, nt4, nt5;

    INV_X1 u_inv_x0 (.A(x0), .ZN(nx0));
    INV_X1 u_inv_x1 (.A(x1), .ZN(nx1));
    INV_X1 u_inv_x2 (.A(x2), .ZN(nx2));
    INV_X1 u_inv_x3 (.A(x3), .ZN(nx3));

    OR2_X1   u_t0 (.A1(x2), .A2(x3), .ZN(t0));
    INV_X1   u_inv_t0 (.A(t0), .ZN(nt0)); 
    OR2_X1   u_t1 (.A1(x1), .A2(x2), .ZN(t1));
    INV_X1   u_inv_t1 (.A(t1), .ZN(nt1)); 
    OAI22_X1 u_t2 (.A1(x3), .A2(t1), .B1(nx3), .B2(nt1), .ZN(t2));
    OAI22_X1 u_t3 (.A1(x0), .A2(t0), .B1(nx0), .B2(nt0), .ZN(t3));
    INV_X1   u_inv_t3 (.A(t3), .ZN(nt3)); 
    OR2_X1   u_t4 (.A1(x1), .A2(t3), .ZN(t4));
    INV_X1   u_inv_t4 (.A(t4), .ZN(nt4));
    OR2_X1   u_t5 (.A1(t2), .A2(t3), .ZN(t5));
    INV_X1   u_inv_t5 (.A(t5), .ZN(nt5)); 
    OAI22_X1 u_t6 (.A1(x1), .A2(t5), .B1(nx1), .B2(nt5), .ZN(t6));
    OAI22_X1 u_t7 (.A1(x2), .A2(t4), .B1(nx2), .B2(nt4), .ZN(t7));

    assign f0 = t6;
    assign f1 = t7;
    assign f2 = t2;
    assign f3 = t3;

endmodule