module d_ff( input clk,d,rst,
output reg q, output wire qbar);

always @(posedge clk or posedge rst) begin
    if(rst) begin
        q<=1'b0;
        //qbar<=1'b1;
    end
    else begin
        q<=d;
        //qbar<=~d;
    end
end
    assign qbar=~q;
endmodule


module ripple_counter (
    input  wire       clk,
    input  wire       rst,
    output wire [3:0] q
);
    wire [3:0] qbar;

    // Structural instantiation: connect each stage's qbar to its own d (toggle)
    // and to the next stage's clk (up-counting on posedge)
    d_ff ff0 (.clk(clk),     .d(qbar[0]), .rst(rst), .q(q[0]), .qbar(qbar[0]));
    d_ff ff1 (.clk(qbar[0]), .d(qbar[1]), .rst(rst), .q(q[1]), .qbar(qbar[1]));
    d_ff ff2 (.clk(qbar[1]), .d(qbar[2]), .rst(rst), .q(q[2]), .qbar(qbar[2]));
    d_ff ff3 (.clk(qbar[2]), .d(qbar[3]), .rst(rst), .q(q[3]), .qbar(qbar[3]));
endmodule