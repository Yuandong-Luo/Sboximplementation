module sbox_lblock_lut_base (
    input  wire X_0, X_1, X_2, X_3,
    output reg  Y_0, Y_1, Y_2, Y_3
);
    wire [3:0] X = {X_0, X_1, X_2, X_3};
    reg  [3:0] Y;

    always @(*) begin
        case (X)
            4'd0:  Y = 4'd14;
            4'd1:  Y = 4'd9;
            4'd2:  Y = 4'd15;
            4'd3:  Y = 4'd0;
            4'd4:  Y = 4'd13;
            4'd5:  Y = 4'd4;
            4'd6:  Y = 4'd10;
            4'd7:  Y = 4'd11;
            4'd8:  Y = 4'd1;
            4'd9:  Y = 4'd2;
            4'd10: Y = 4'd8;
            4'd11: Y = 4'd3;
            4'd12: Y = 4'd7;
            4'd13: Y = 4'd6;
            4'd14: Y = 4'd12;
            4'd15: Y = 4'd5;
            default: Y = 4'd0;
        endcase
    end

    always @(*) begin
        Y_0 = Y[3];
        Y_1 = Y[2];
        Y_2 = Y[1];
        Y_3 = Y[0];
    end
endmodule