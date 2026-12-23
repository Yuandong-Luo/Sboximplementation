module sbox_KECCAK_INV (
    input  wire X_0, X_1, X_2, X_3, X_4,
    output reg  Y_0, Y_1, Y_2, Y_3, Y_4
);
    wire [4:0] X = {X_0, X_1, X_2, X_3, X_4};
    reg  [4:0] Y;

    always @(*) begin
        case (X)
            5'd0:  Y = 5'd0;
            5'd1:  Y = 5'd11;
            5'd2:  Y = 5'd22;
            5'd3:  Y = 5'd9;
            5'd4:  Y = 5'd13;
            5'd5:  Y = 5'd4;
            5'd6:  Y = 5'd18;
            5'd7:  Y = 5'd15;
            5'd8:  Y = 5'd26;
            5'd9:  Y = 5'd1;
            5'd10: Y = 5'd8;
            5'd11: Y = 5'd3;
            5'd12: Y = 5'd5;
            5'd13: Y = 5'd12;
            5'd14: Y = 5'd30;
            5'd15: Y = 5'd7;
            5'd16: Y = 5'd21;
            5'd17: Y = 5'd20;
            5'd18: Y = 5'd2;
            5'd19: Y = 5'd23;
            5'd20: Y = 5'd16;
            5'd21: Y = 5'd17;
            5'd22: Y = 5'd6;
            5'd23: Y = 5'd19;
            5'd24: Y = 5'd10;
            5'd25: Y = 5'd27;
            5'd26: Y = 5'd24;
            5'd27: Y = 5'd25;
            5'd28: Y = 5'd29;
            5'd29: Y = 5'd28;
            5'd30: Y = 5'd14;
            5'd31: Y = 5'd31;
            default: Y = 5'd0;
        endcase
    end

    always @(*) begin
        Y_0 = Y[4];
        Y_1 = Y[3];
        Y_2 = Y[2];
        Y_3 = Y[1];
        Y_4 = Y[0];
    end
endmodule