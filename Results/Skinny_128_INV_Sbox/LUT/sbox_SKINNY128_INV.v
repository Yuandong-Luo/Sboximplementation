module sbox_SKINNY-128_INV(
    input  wire X_0, X_1, X_2, X_3, X_4, X_5, X_6, X_7,
    output reg  Y_0, Y_1, Y_2, Y_3, Y_4, Y_5, Y_6, Y_7
);

    wire [7:0] X = {X_0, X_1, X_2, X_3, X_4, X_5, X_6, X_7};
    reg  [7:0] Y;

    always @(*) begin
        case (X)
            8'h00: Y = 8'hac;
            8'h01: Y = 8'he8;
            8'h02: Y = 8'h68;
            8'h03: Y = 8'h3c;
            8'h04: Y = 8'h6c;
            8'h05: Y = 8'h38;
            8'h06: Y = 8'ha8;
            8'h07: Y = 8'hec;
            8'h08: Y = 8'haa;
            8'h09: Y = 8'hae;
            8'h0a: Y = 8'h3a;
            8'h0b: Y = 8'h3e;
            8'h0c: Y = 8'h6a;
            8'h0d: Y = 8'h6e;
            8'h0e: Y = 8'hea;
            8'h0f: Y = 8'hee;

            8'h10: Y = 8'ha6;
            8'h11: Y = 8'ha3;
            8'h12: Y = 8'h33;
            8'h13: Y = 8'h36;
            8'h14: Y = 8'h66;
            8'h15: Y = 8'h63;
            8'h16: Y = 8'he3;
            8'h17: Y = 8'he6;
            8'h18: Y = 8'he1;
            8'h19: Y = 8'ha4;
            8'h1a: Y = 8'h61;
            8'h1b: Y = 8'h34;
            8'h1c: Y = 8'h31;
            8'h1d: Y = 8'h64;
            8'h1e: Y = 8'ha1;
            8'h1f: Y = 8'he4;

            8'h20: Y = 8'h8d;
            8'h21: Y = 8'hc9;
            8'h22: Y = 8'h49;
            8'h23: Y = 8'h1d;
            8'h24: Y = 8'h4d;
            8'h25: Y = 8'h19;
            8'h26: Y = 8'h89;
            8'h27: Y = 8'hcd;
            8'h28: Y = 8'h8b;
            8'h29: Y = 8'h8f;
            8'h2a: Y = 8'h1b;
            8'h2b: Y = 8'h1f;
            8'h2c: Y = 8'h4b;
            8'h2d: Y = 8'h4f;
            8'h2e: Y = 8'hcb;
            8'h2f: Y = 8'hcf;

            8'h30: Y = 8'h85;
            8'h31: Y = 8'hc0;
            8'h32: Y = 8'h40;
            8'h33: Y = 8'h15;
            8'h34: Y = 8'h45;
            8'h35: Y = 8'h10;
            8'h36: Y = 8'h80;
            8'h37: Y = 8'hc5;
            8'h38: Y = 8'h82;
            8'h39: Y = 8'h87;
            8'h3a: Y = 8'h12;
            8'h3b: Y = 8'h17;
            8'h3c: Y = 8'h42;
            8'h3d: Y = 8'h47;
            8'h3e: Y = 8'hc2;
            8'h3f: Y = 8'hc7;

            8'h40: Y = 8'h96;
            8'h41: Y = 8'h93;
            8'h42: Y = 8'h03;
            8'h43: Y = 8'h06;
            8'h44: Y = 8'h56;
            8'h45: Y = 8'h53;
            8'h46: Y = 8'hd3;
            8'h47: Y = 8'hd6;
            8'h48: Y = 8'hd1;
            8'h49: Y = 8'h94;
            8'h4a: Y = 8'h51;
            8'h4b: Y = 8'h04;
            8'h4c: Y = 8'h01;
            8'h4d: Y = 8'h54;
            8'h4e: Y = 8'h91;
            8'h4f: Y = 8'hd4;

            8'h50: Y = 8'h9c;
            8'h51: Y = 8'hd8;
            8'h52: Y = 8'h58;
            8'h53: Y = 8'h0c;
            8'h54: Y = 8'h5c;
            8'h55: Y = 8'h08;
            8'h56: Y = 8'h98;
            8'h57: Y = 8'hdc;
            8'h58: Y = 8'h9a;
            8'h59: Y = 8'h9e;
            8'h5a: Y = 8'h0a;
            8'h5b: Y = 8'h0e;
            8'h5c: Y = 8'h5a;
            8'h5d: Y = 8'h5e;
            8'h5e: Y = 8'hda;
            8'h5f: Y = 8'hde;

            8'h60: Y = 8'h95;
            8'h61: Y = 8'hd0;
            8'h62: Y = 8'h50;
            8'h63: Y = 8'h05;
            8'h64: Y = 8'h55;
            8'h65: Y = 8'h00;
            8'h66: Y = 8'h90;
            8'h67: Y = 8'hd5;
            8'h68: Y = 8'h92;
            8'h69: Y = 8'h97;
            8'h6a: Y = 8'h02;
            8'h6b: Y = 8'h07;
            8'h6c: Y = 8'h52;
            8'h6d: Y = 8'h57;
            8'h6e: Y = 8'hd2;
            8'h6f: Y = 8'hd7;

            8'h70: Y = 8'h9d;
            8'h71: Y = 8'hd9;
            8'h72: Y = 8'h59;
            8'h73: Y = 8'h0d;
            8'h74: Y = 8'h5d;
            8'h75: Y = 8'h09;
            8'h76: Y = 8'h99;
            8'h77: Y = 8'hdd;
            8'h78: Y = 8'h9b;
            8'h79: Y = 8'h9f;
            8'h7a: Y = 8'h0b;
            8'h7b: Y = 8'h0f;
            8'h7c: Y = 8'h5b;
            8'h7d: Y = 8'h5f;
            8'h7e: Y = 8'hdb;
            8'h7f: Y = 8'hdf;

            8'h80: Y = 8'h16;
            8'h81: Y = 8'h13;
            8'h82: Y = 8'h83;
            8'h83: Y = 8'h86;
            8'h84: Y = 8'h46;
            8'h85: Y = 8'h43;
            8'h86: Y = 8'hc3;
            8'h87: Y = 8'hc6;
            8'h88: Y = 8'h41;
            8'h89: Y = 8'h14;
            8'h8a: Y = 8'hc1;
            8'h8b: Y = 8'h84;
            8'h8c: Y = 8'h81;
            8'h8d: Y = 8'hc4;
            8'h8e: Y = 8'h11;
            8'h8f: Y = 8'h44;

            8'h90: Y = 8'h1c;
            8'h91: Y = 8'h48;
            8'h92: Y = 8'hc8;
            8'h93: Y = 8'h8c;
            8'h94: Y = 8'h4c;
            8'h95: Y = 8'h18;
            8'h96: Y = 8'h88;
            8'h97: Y = 8'hcc;
            8'h98: Y = 8'h1a;
            8'h99: Y = 8'h1e;
            8'h9a: Y = 8'h8a;
            8'h9b: Y = 8'h8e;
            8'h9c: Y = 8'h4a;
            8'h9d: Y = 8'h4e;
            8'h9e: Y = 8'hca;
            8'h9f: Y = 8'hce;

            8'ha0: Y = 8'h35;
            8'ha1: Y = 8'h60;
            8'ha2: Y = 8'he0;
            8'ha3: Y = 8'ha5;
            8'ha4: Y = 8'h65;
            8'ha5: Y = 8'h30;
            8'ha6: Y = 8'ha0;
            8'ha7: Y = 8'he5;
            8'ha8: Y = 8'h32;
            8'ha9: Y = 8'h37;
            8'haa: Y = 8'ha2;
            8'hab: Y = 8'ha7;
            8'hac: Y = 8'h62;
            8'had: Y = 8'h67;
            8'hae: Y = 8'he2;
            8'haf: Y = 8'he7;

            8'hb0: Y = 8'h3d;
            8'hb1: Y = 8'h69;
            8'hb2: Y = 8'he9;
            8'hb3: Y = 8'had;
            8'hb4: Y = 8'h6d;
            8'hb5: Y = 8'h39;
            8'hb6: Y = 8'ha9;
            8'hb7: Y = 8'hed;
            8'hb8: Y = 8'h3b;
            8'hb9: Y = 8'h3f;
            8'hba: Y = 8'hab;
            8'hbb: Y = 8'haf;
            8'hbc: Y = 8'h6b;
            8'hbd: Y = 8'h6f;
            8'hbe: Y = 8'heb;
            8'hbf: Y = 8'hef;

            8'hc0: Y = 8'h26;
            8'hc1: Y = 8'h23;
            8'hc2: Y = 8'hb3;
            8'hc3: Y = 8'hb6;
            8'hc4: Y = 8'h76;
            8'hc5: Y = 8'h73;
            8'hc6: Y = 8'hf3;
            8'hc7: Y = 8'hf6;
            8'hc8: Y = 8'h71;
            8'hc9: Y = 8'h24;
            8'hca: Y = 8'hf1;
            8'hcb: Y = 8'hb4;
            8'hcc: Y = 8'hb1;
            8'hcd: Y = 8'hf4;
            8'hce: Y = 8'h21;
            8'hcf: Y = 8'h74;

            8'hd0: Y = 8'h2c;
            8'hd1: Y = 8'h78;
            8'hd2: Y = 8'hf8;
            8'hd3: Y = 8'hbc;
            8'hd4: Y = 8'h7c;
            8'hd5: Y = 8'h28;
            8'hd6: Y = 8'hb8;
            8'hd7: Y = 8'hfc;
            8'hd8: Y = 8'h2a;
            8'hd9: Y = 8'h2e;
            8'hda: Y = 8'hba;
            8'hdb: Y = 8'hbe;
            8'hdc: Y = 8'h7a;
            8'hdd: Y = 8'h7e;
            8'hde: Y = 8'hfa;
            8'hdf: Y = 8'hfe;

            8'he0: Y = 8'h25;
            8'he1: Y = 8'h70;
            8'he2: Y = 8'hf0;
            8'he3: Y = 8'hb5;
            8'he4: Y = 8'h75;
            8'he5: Y = 8'h20;
            8'he6: Y = 8'hb0;
            8'he7: Y = 8'hf5;
            8'he8: Y = 8'h22;
            8'he9: Y = 8'h27;
            8'hea: Y = 8'hb2;
            8'heb: Y = 8'hb7;
            8'hec: Y = 8'h72;
            8'hed: Y = 8'h77;
            8'hee: Y = 8'hf2;
            8'hef: Y = 8'hf7;

            8'hf0: Y = 8'h2d;
            8'hf1: Y = 8'h79;
            8'hf2: Y = 8'hf9;
            8'hf3: Y = 8'hbd;
            8'hf4: Y = 8'h7d;
            8'hf5: Y = 8'h29;
            8'hf6: Y = 8'hb9;
            8'hf7: Y = 8'hfd;
            8'hf8: Y = 8'h2b;
            8'hf9: Y = 8'h2f;
            8'hfa: Y = 8'hbb;
            8'hfb: Y = 8'hbf;
            8'hfc: Y = 8'h7b;
            8'hfd: Y = 8'h7f;
            8'hfe: Y = 8'hfb;
            8'hff: Y = 8'hff;

            default: Y = 8'h00;
        endcase
    end

    always @(*) begin
        Y_0 = Y[7];
        Y_1 = Y[6];
        Y_2 = Y[5];
        Y_3 = Y[4];
        Y_4 = Y[3];
        Y_5 = Y[2];
        Y_6 = Y[1];
        Y_7 = Y[0];
    end

endmodule