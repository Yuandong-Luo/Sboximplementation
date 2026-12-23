module sbox_LBLOCK(
    input  wire x0, x1, x2, x3,
    output wire f0, f1, f2, f3
);
    wire t0, t1, t2, t3, t4, t5, t6, t7, t8, t9;
    
    wire not_x0, not_x1, not_x2, not_x3;
    wire not_t0, not_t1, not_t3, not_t4, not_t6, not_t8;

    INV_X1 u_inv_x0 (.A(x0), .ZN(not_x0));
    INV_X1 u_inv_x1 (.A(x1), .ZN(not_x1));
    INV_X1 u_inv_x2 (.A(x2), .ZN(not_x2));
    INV_X1 u_inv_x3 (.A(x3), .ZN(not_x3));

    OR2_X1   u_t0 (.A1(x2), .A2(x3), .ZN(t0));
    INV_X1   u_inv_t0 (.A(t0), .ZN(not_t0)); 

    OAI22_X1 u_t1 (.A1(x0), .A2(t0), .B1(not_x0), .B2(not_t0), .ZN(t1));
    INV_X1   u_inv_t1 (.A(t1), .ZN(not_t1));

    OAI22_X1 u_t2 (.A1(x1), .A2(t1), .B1(not_x1), .B2(not_t1), .ZN(t2));

    NAND2_X1 u_t3 (.A1(x2), .A2(t2), .ZN(t3));
    INV_X1   u_inv_t3 (.A(t3), .ZN(not_t3));

    OAI22_X1 u_t4 (.A1(x0), .A2(t3), .B1(not_x0), .B2(not_t3), .ZN(t4));
    INV_X1   u_inv_t4 (.A(t4), .ZN(not_t4));

    OAI22_X1 u_t5 (.A1(x3), .A2(t4), .B1(not_x3), .B2(not_t4), .ZN(t5));

    NOR2_X1  u_t6 (.A1(t2), .A2(t5), .ZN(t6));
    INV_X1   u_inv_t6 (.A(t6), .ZN(not_t6));

    OAI22_X1 u_t7 (.A1(x3), .A2(t6), .B1(not_x3), .B2(not_t6), .ZN(t7));

    NAND2_X1 u_t8 (.A1(t5), .A2(t7), .ZN(t8));
    INV_X1   u_inv_t8 (.A(t8), .ZN(not_t8));

    OAI22_X1 u_t9 (.A1(x2), .A2(t8), .B1(not_x2), .B2(not_t8), .ZN(t9));
	
    assign f3 = t7; 
    assign f2 = t9; 
    assign f1 = t5; 
    assign f0 = t2; 

endmodule