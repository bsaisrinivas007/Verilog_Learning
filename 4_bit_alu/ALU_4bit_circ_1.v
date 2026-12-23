module FA(input [3:0] A, B, input cin, output [4:0] y);
    assign y = A + B + cin;
endmodule

module FS(input [3:0] A, B, input cin, output [4:0] y);
    assign y = A - B - cin;
endmodule

module arithmetic(input [3:0] A, B, input cin, input [1:0] sel, output reg [4:0] y);
    wire [4:0] add_out, sub_out, inc_a_out, inc_b_out;

    // Instantiate submodules OUTSIDE the always block, with instance names
    FA u_add   (.A(A), .B(B),       .cin(cin), .y(add_out));
    FS u_sub   (.A(A), .B(B),       .cin(cin), .y(sub_out));
    FA u_inc_a (.A(A), .B(4'b0001), .cin(cin), .y(inc_a_out));
    FA u_inc_b (.A(B), .B(4'b0001), .cin(cin), .y(inc_b_out));

    always @(*) begin
        case (sel)
            2'b00: y = add_out;
            2'b01: y = sub_out;
            2'b10: y = inc_a_out;
            2'b11: y = inc_b_out;
            default: y = 5'b00000;
        endcase
    end
endmodule

module logical_op(input [3:0] A, B, input cin, input [1:0] sel, output reg [4:0] y);
    always @(*) begin
        case (sel)
            2'b00: y = {1'b0, A | B};
            2'b01: y = {1'b0, A & B};
            2'b10: y = {1'b0, A ^ B};
            2'b11: y = {1'b0, ~A};
            default: y = 5'b00000;
        endcase
    end
endmodule

module shift(input [3:0] A, B, input cin, input [1:0] sel, output reg [4:0] y);
    always @(*) begin
        case (sel)
            2'b00: y = {1'b0, A << 1};
            2'b01: y = {1'b0, A >> 1};
            2'b10: y = {1'b0, B << 1};
            2'b11: y = {1'b0, B >> 1};
            default: y = 5'b00000;
        endcase
    end
endmodule

module ALU_4bit_circ(
    input  [3:0] A, B,
    input  [1:0] mode, sel,
    input        cin,
    output reg [4:0] y
);
    wire [4:0] arith_y, logic_y, shift_y;

    // Instantiate submodules OUTSIDE the always block, with instance names
    arithmetic u_arith (.A(A), .B(B), .cin(cin), .sel(sel), .y(arith_y));
    logical_op u_logic (.A(A), .B(B), .cin(cin), .sel(sel), .y(logic_y));
    shift      u_shift (.A(A), .B(B), .cin(cin), .sel(sel), .y(shift_y));

    always @(*) begin
        case (mode)
            2'b00: y = arith_y;
            2'b01: y = logic_y;
            2'b10: y = shift_y;
            2'b11: y = {1'b0, A};
            default: y = 5'b00000;
        endcase
    end
endmodule
