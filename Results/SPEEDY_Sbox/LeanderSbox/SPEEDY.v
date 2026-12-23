module sbox_SPEEDY (
    input  wire x0, x1, x2, x3, x4, x5,
    output wire f0, f1, f2, f3, f4, f5
);

    wire nx0, nx1, nx2, nx3, nx4, nx5;
    INV_X1 inv_x0 (.A(x0), .ZN(nx0));
    INV_X1 inv_x1 (.A(x1), .ZN(nx1));
    INV_X1 inv_x2 (.A(x2), .ZN(nx2));
    INV_X1 inv_x3 (.A(x3), .ZN(nx3));
    INV_X1 inv_x4 (.A(x4), .ZN(nx4));
    INV_X1 inv_x5 (.A(x5), .ZN(nx5));

    // ==========================================
    // y0 = (x3 & ~x5) | (x3 & x4 & x2) | (~x3 & x1 & x0) | (x5 & x4 & x1)
    // ==========================================
    wire y0_p0_nand, y0_p0;
    wire y0_p1_0_nand, y0_p1_0, y0_p1_nand, y0_p1;
    wire y0_p2_0_nand, y0_p2_0, y0_p2_nand, y0_p2;
    wire y0_p3_0_nand, y0_p3_0, y0_p3_nand, y0_p3;
    wire y0_s0_nor, y0_s0, y0_s1_nor, y0_s1, y0_out_nor;
    
    NAND2_X1 nand_y0_p0   (.A1(x3),  .A2(nx5), .ZN(y0_p0_nand));
    INV_X1   inv_y0_p0    (.A(y0_p0_nand),     .ZN(y0_p0));

    NAND2_X1 nand_y0_p1_0 (.A1(x4),  .A2(x2),  .ZN(y0_p1_0_nand));
    INV_X1   inv_y0_p1_0  (.A(y0_p1_0_nand),   .ZN(y0_p1_0));
    NAND2_X1 nand_y0_p1   (.A1(x3),  .A2(y0_p1_0), .ZN(y0_p1_nand));
    INV_X1   inv_y0_p1    (.A(y0_p1_nand),     .ZN(y0_p1));

    NAND2_X1 nand_y0_p2_0 (.A1(x1),  .A2(x0),  .ZN(y0_p2_0_nand));
    INV_X1   inv_y0_p2_0  (.A(y0_p2_0_nand),   .ZN(y0_p2_0));
    NAND2_X1 nand_y0_p2   (.A1(nx3), .A2(y0_p2_0), .ZN(y0_p2_nand));
    INV_X1   inv_y0_p2    (.A(y0_p2_nand),     .ZN(y0_p2));

    NAND2_X1 nand_y0_p3_0 (.A1(x4),  .A2(x1),  .ZN(y0_p3_0_nand));
    INV_X1   inv_y0_p3_0  (.A(y0_p3_0_nand),   .ZN(y0_p3_0));
    NAND2_X1 nand_y0_p3   (.A1(x5),  .A2(y0_p3_0), .ZN(y0_p3_nand));
    INV_X1   inv_y0_p3    (.A(y0_p3_nand),     .ZN(y0_p3));

    NOR2_X1  nor_y0_s0    (.A1(y0_p0), .A2(y0_p1), .ZN(y0_s0_nor));
    INV_X1   inv_y0_s0    (.A(y0_s0_nor),          .ZN(y0_s0));
    
    NOR2_X1  nor_y0_s1    (.A1(y0_p2), .A2(y0_p3), .ZN(y0_s1_nor));
    INV_X1   inv_y0_s1    (.A(y0_s1_nor),          .ZN(y0_s1));
    
    NOR2_X1  nor_y0_out   (.A1(y0_s0), .A2(y0_s1), .ZN(y0_out_nor));
    INV_X1   inv_y0_out   (.A(y0_out_nor),         .ZN(f0));


    // ==========================================
    // y1 = (x5 & x3 & ~x2) | (~x5 & x3 & ~x4) | (x5 & x2 & x0) | (~x3 & ~x0 & x1)
    // ==========================================
    wire y1_p0_0_nand, y1_p0_0, y1_p0_nand, y1_p0;
    wire y1_p1_0_nand, y1_p1_0, y1_p1_nand, y1_p1;
    wire y1_p2_0_nand, y1_p2_0, y1_p2_nand, y1_p2;
    wire y1_p3_0_nand, y1_p3_0, y1_p3_nand, y1_p3;
    wire y1_s0_nor, y1_s0, y1_s1_nor, y1_s1, y1_out_nor;

    NAND2_X1 nand_y1_p0_0 (.A1(x3),  .A2(nx2), .ZN(y1_p0_0_nand));
    INV_X1   inv_y1_p0_0  (.A(y1_p0_0_nand),   .ZN(y1_p0_0));
    NAND2_X1 nand_y1_p0   (.A1(x5),  .A2(y1_p0_0), .ZN(y1_p0_nand));
    INV_X1   inv_y1_p0    (.A(y1_p0_nand),     .ZN(y1_p0));

    NAND2_X1 nand_y1_p1_0 (.A1(x3),  .A2(nx4), .ZN(y1_p1_0_nand));
    INV_X1   inv_y1_p1_0  (.A(y1_p1_0_nand),   .ZN(y1_p1_0));
    NAND2_X1 nand_y1_p1   (.A1(nx5), .A2(y1_p1_0), .ZN(y1_p1_nand));
    INV_X1   inv_y1_p1    (.A(y1_p1_nand),     .ZN(y1_p1));

    NAND2_X1 nand_y1_p2_0 (.A1(x2),  .A2(x0),  .ZN(y1_p2_0_nand));
    INV_X1   inv_y1_p2_0  (.A(y1_p2_0_nand),   .ZN(y1_p2_0));
    NAND2_X1 nand_y1_p2   (.A1(x5),  .A2(y1_p2_0), .ZN(y1_p2_nand));
    INV_X1   inv_y1_p2    (.A(y1_p2_nand),     .ZN(y1_p2));

    NAND2_X1 nand_y1_p3_0 (.A1(nx0), .A2(x1),  .ZN(y1_p3_0_nand));
    INV_X1   inv_y1_p3_0  (.A(y1_p3_0_nand),   .ZN(y1_p3_0));
    NAND2_X1 nand_y1_p3   (.A1(nx3), .A2(y1_p3_0), .ZN(y1_p3_nand));
    INV_X1   inv_y1_p3    (.A(y1_p3_nand),     .ZN(y1_p3));

    NOR2_X1  nor_y1_s0    (.A1(y1_p0), .A2(y1_p1), .ZN(y1_s0_nor));
    INV_X1   inv_y1_s0    (.A(y1_s0_nor),          .ZN(y1_s0));
    
    NOR2_X1  nor_y1_s1    (.A1(y1_p2), .A2(y1_p3), .ZN(y1_s1_nor));
    INV_X1   inv_y1_s1    (.A(y1_s1_nor),          .ZN(y1_s1));
    
    NOR2_X1  nor_y1_out   (.A1(y1_s0), .A2(y1_s1), .ZN(y1_out_nor));
    INV_X1   inv_y1_out   (.A(y1_out_nor),         .ZN(f1));


    // ==========================================
    // y2 = (~x3 & x0 & x4) | (x3 & x0 & x1) | (~x3 & ~x4 & x2) | (~x0 & ~x2 & ~x5)
    // ==========================================
    wire y2_p0_0_nand, y2_p0_0, y2_p0_nand, y2_p0;
    wire y2_p1_0_nand, y2_p1_0, y2_p1_nand, y2_p1;
    wire y2_p2_0_nand, y2_p2_0, y2_p2_nand, y2_p2;
    wire y2_p3_0_nand, y2_p3_0, y2_p3_nand, y2_p3;
    wire y2_s0_nor, y2_s0, y2_s1_nor, y2_s1, y2_out_nor;

    NAND2_X1 nand_y2_p0_0 (.A1(x0),  .A2(x4),  .ZN(y2_p0_0_nand));
    INV_X1   inv_y2_p0_0  (.A(y2_p0_0_nand),   .ZN(y2_p0_0));
    NAND2_X1 nand_y2_p0   (.A1(nx3), .A2(y2_p0_0), .ZN(y2_p0_nand));
    INV_X1   inv_y2_p0    (.A(y2_p0_nand),     .ZN(y2_p0));

    NAND2_X1 nand_y2_p1_0 (.A1(x0),  .A2(x1),  .ZN(y2_p1_0_nand));
    INV_X1   inv_y2_p1_0  (.A(y2_p1_0_nand),   .ZN(y2_p1_0));
    NAND2_X1 nand_y2_p1   (.A1(x3),  .A2(y2_p1_0), .ZN(y2_p1_nand));
    INV_X1   inv_y2_p1    (.A(y2_p1_nand),     .ZN(y2_p1));

    NAND2_X1 nand_y2_p2_0 (.A1(nx4), .A2(x2),  .ZN(y2_p2_0_nand));
    INV_X1   inv_y2_p2_0  (.A(y2_p2_0_nand),   .ZN(y2_p2_0));
    NAND2_X1 nand_y2_p2   (.A1(nx3), .A2(y2_p2_0), .ZN(y2_p2_nand));
    INV_X1   inv_y2_p2    (.A(y2_p2_nand),     .ZN(y2_p2));

    NAND2_X1 nand_y2_p3_0 (.A1(nx2), .A2(nx5), .ZN(y2_p3_0_nand));
    INV_X1   inv_y2_p3_0  (.A(y2_p3_0_nand),   .ZN(y2_p3_0));
    NAND2_X1 nand_y2_p3   (.A1(nx0), .A2(y2_p3_0), .ZN(y2_p3_nand));
    INV_X1   inv_y2_p3    (.A(y2_p3_nand),     .ZN(y2_p3));

    NOR2_X1  nor_y2_s0    (.A1(y2_p0), .A2(y2_p1), .ZN(y2_s0_nor));
    INV_X1   inv_y2_s0    (.A(y2_s0_nor),          .ZN(y2_s0));
    
    NOR2_X1  nor_y2_s1    (.A1(y2_p2), .A2(y2_p3), .ZN(y2_s1_nor));
    INV_X1   inv_y2_s1    (.A(y2_s1_nor),          .ZN(y2_s1));
    
    NOR2_X1  nor_y2_out   (.A1(y2_s0), .A2(y2_s1), .ZN(y2_out_nor));
    INV_X1   inv_y2_out   (.A(y2_out_nor),         .ZN(f2));


    // ==========================================
    // y3 = (~x0 & x2 & ~x3) | (x0 & x2 & x4) | (x0 & ~x2 & x5) | (~x0 & x3 & x1)
    // ==========================================
    wire y3_p0_0_nand, y3_p0_0, y3_p0_nand, y3_p0;
    wire y3_p1_0_nand, y3_p1_0, y3_p1_nand, y3_p1;
    wire y3_p2_0_nand, y3_p2_0, y3_p2_nand, y3_p2;
    wire y3_p3_0_nand, y3_p3_0, y3_p3_nand, y3_p3;
    wire y3_s0_nor, y3_s0, y3_s1_nor, y3_s1, y3_out_nor;

    NAND2_X1 nand_y3_p0_0 (.A1(x2),  .A2(nx3), .ZN(y3_p0_0_nand));
    INV_X1   inv_y3_p0_0  (.A(y3_p0_0_nand),   .ZN(y3_p0_0));
    NAND2_X1 nand_y3_p0   (.A1(nx0), .A2(y3_p0_0), .ZN(y3_p0_nand));
    INV_X1   inv_y3_p0    (.A(y3_p0_nand),     .ZN(y3_p0));

    NAND2_X1 nand_y3_p1_0 (.A1(x2),  .A2(x4),  .ZN(y3_p1_0_nand));
    INV_X1   inv_y3_p1_0  (.A(y3_p1_0_nand),   .ZN(y3_p1_0));
    NAND2_X1 nand_y3_p1   (.A1(x0),  .A2(y3_p1_0), .ZN(y3_p1_nand));
    INV_X1   inv_y3_p1    (.A(y3_p1_nand),     .ZN(y3_p1));

    NAND2_X1 nand_y3_p2_0 (.A1(nx2), .A2(x5),  .ZN(y3_p2_0_nand));
    INV_X1   inv_y3_p2_0  (.A(y3_p2_0_nand),   .ZN(y3_p2_0));
    NAND2_X1 nand_y3_p2   (.A1(x0),  .A2(y3_p2_0), .ZN(y3_p2_nand));
    INV_X1   inv_y3_p2    (.A(y3_p2_nand),     .ZN(y3_p2));

    NAND2_X1 nand_y3_p3_0 (.A1(x3),  .A2(x1),  .ZN(y3_p3_0_nand));
    INV_X1   inv_y3_p3_0  (.A(y3_p3_0_nand),   .ZN(y3_p3_0));
    NAND2_X1 nand_y3_p3   (.A1(nx0), .A2(y3_p3_0), .ZN(y3_p3_nand));
    INV_X1   inv_y3_p3    (.A(y3_p3_nand),     .ZN(y3_p3));

    NOR2_X1  nor_y3_s0    (.A1(y3_p0), .A2(y3_p1), .ZN(y3_s0_nor));
    INV_X1   inv_y3_s0    (.A(y3_s0_nor),          .ZN(y3_s0));
    
    NOR2_X1  nor_y3_s1    (.A1(y3_p2), .A2(y3_p3), .ZN(y3_s1_nor));
    INV_X1   inv_y3_s1    (.A(y3_s1_nor),          .ZN(y3_s1));
    
    NOR2_X1  nor_y3_out   (.A1(y3_s0), .A2(y3_s1), .ZN(y3_out_nor));
    INV_X1   inv_y3_out   (.A(y3_out_nor),         .ZN(f3));


    // ==========================================
    // y4 = (x0 & ~x3) | (x0 & ~x4 & ~x2) | (~x0 & x4 & x5) | (~x4 & ~x2 & x1)
    // ==========================================
    wire y4_p0_nand, y4_p0;
    wire y4_p1_0_nand, y4_p1_0, y4_p1_nand, y4_p1;
    wire y4_p2_0_nand, y4_p2_0, y4_p2_nand, y4_p2;
    wire y4_p3_0_nand, y4_p3_0, y4_p3_nand, y4_p3;
    wire y4_s0_nor, y4_s0, y4_s1_nor, y4_s1, y4_out_nor;

    NAND2_X1 nand_y4_p0   (.A1(x0),  .A2(nx3), .ZN(y4_p0_nand));
    INV_X1   inv_y4_p0    (.A(y4_p0_nand),     .ZN(y4_p0));

    NAND2_X1 nand_y4_p1_0 (.A1(nx4), .A2(nx2), .ZN(y4_p1_0_nand));
    INV_X1   inv_y4_p1_0  (.A(y4_p1_0_nand),   .ZN(y4_p1_0));
    NAND2_X1 nand_y4_p1   (.A1(x0),  .A2(y4_p1_0), .ZN(y4_p1_nand));
    INV_X1   inv_y4_p1    (.A(y4_p1_nand),     .ZN(y4_p1));

    NAND2_X1 nand_y4_p2_0 (.A1(x4),  .A2(x5),  .ZN(y4_p2_0_nand));
    INV_X1   inv_y4_p2_0  (.A(y4_p2_0_nand),   .ZN(y4_p2_0));
    NAND2_X1 nand_y4_p2   (.A1(nx0), .A2(y4_p2_0), .ZN(y4_p2_nand));
    INV_X1   inv_y4_p2    (.A(y4_p2_nand),     .ZN(y4_p2));

    NAND2_X1 nand_y4_p3_0 (.A1(nx2), .A2(x1),  .ZN(y4_p3_0_nand));
    INV_X1   inv_y4_p3_0  (.A(y4_p3_0_nand),   .ZN(y4_p3_0));
    NAND2_X1 nand_y4_p3   (.A1(nx4), .A2(y4_p3_0), .ZN(y4_p3_nand));
    INV_X1   inv_y4_p3    (.A(y4_p3_nand),     .ZN(y4_p3));

    NOR2_X1  nor_y4_s0    (.A1(y4_p0), .A2(y4_p1), .ZN(y4_s0_nor));
    INV_X1   inv_y4_s0    (.A(y4_s0_nor),          .ZN(y4_s0));
    
    NOR2_X1  nor_y4_s1    (.A1(y4_p2), .A2(y4_p3), .ZN(y4_s1_nor));
    INV_X1   inv_y4_s1    (.A(y4_s1_nor),          .ZN(y4_s1));
    
    NOR2_X1  nor_y4_out   (.A1(y4_s0), .A2(y4_s1), .ZN(y4_out_nor));
    INV_X1   inv_y4_out   (.A(y4_out_nor),         .ZN(f4));


    // ==========================================
    // y5 = (x2 & x5) | (~x2 & ~x1 & x4) | (x2 & x1 & x0) | (~x1 & x0 & x3)
    // ==========================================
    wire y5_p0_nand, y5_p0;
    wire y5_p1_0_nand, y5_p1_0, y5_p1_nand, y5_p1;
    wire y5_p2_0_nand, y5_p2_0, y5_p2_nand, y5_p2;
    wire y5_p3_0_nand, y5_p3_0, y5_p3_nand, y5_p3;
    wire y5_s0_nor, y5_s0, y5_s1_nor, y5_s1, y5_out_nor;

    NAND2_X1 nand_y5_p0   (.A1(x2),  .A2(x5),  .ZN(y5_p0_nand));
    INV_X1   inv_y5_p0    (.A(y5_p0_nand),     .ZN(y5_p0));

    NAND2_X1 nand_y5_p1_0 (.A1(nx1), .A2(x4),  .ZN(y5_p1_0_nand));
    INV_X1   inv_y5_p1_0  (.A(y5_p1_0_nand),   .ZN(y5_p1_0));
    NAND2_X1 nand_y5_p1   (.A1(nx2), .A2(y5_p1_0), .ZN(y5_p1_nand));
    INV_X1   inv_y5_p1    (.A(y5_p1_nand),     .ZN(y5_p1));

    NAND2_X1 nand_y5_p2_0 (.A1(x1),  .A2(x0),  .ZN(y5_p2_0_nand));
    INV_X1   inv_y5_p2_0  (.A(y5_p2_0_nand),   .ZN(y5_p2_0));
    NAND2_X1 nand_y5_p2   (.A1(x2),  .A2(y5_p2_0), .ZN(y5_p2_nand));
    INV_X1   inv_y5_p2    (.A(y5_p2_nand),     .ZN(y5_p2));

    NAND2_X1 nand_y5_p3_0 (.A1(x0),  .A2(x3),  .ZN(y5_p3_0_nand));
    INV_X1   inv_y5_p3_0  (.A(y5_p3_0_nand),   .ZN(y5_p3_0));
    NAND2_X1 nand_y5_p3   (.A1(nx1), .A2(y5_p3_0), .ZN(y5_p3_nand));
    INV_X1   inv_y5_p3    (.A(y5_p3_nand),     .ZN(y5_p3));

    NOR2_X1  nor_y5_s0    (.A1(y5_p0), .A2(y5_p1), .ZN(y5_s0_nor));
    INV_X1   inv_y5_s0    (.A(y5_s0_nor),          .ZN(y5_s0));
    
    NOR2_X1  nor_y5_s1    (.A1(y5_p2), .A2(y5_p3), .ZN(y5_s1_nor));
    INV_X1   inv_y5_s1    (.A(y5_s1_nor),          .ZN(y5_s1));
    
    NOR2_X1  nor_y5_out   (.A1(y5_s0), .A2(y5_s1), .ZN(y5_out_nor));
    INV_X1   inv_y5_out   (.A(y5_out_nor),         .ZN(f5));

endmodule