`timescale 1ns/1ps
module tb_ripple_counter;

    reg clk,rst;
    wire [3:0]q;
        ripple_counter uut (
        .clk(clk),
        .rst(rst),
        .q(q)
    );

    initial clk=1'b0;
always #5 clk=~clk;

initial begin
    $dumpfile("ripple_counter.vcd");
    $dumpvars(0,tb_ripple_counter);
    $display("simulation start");
    $display("-----------------------------------------------");
    $monitor("t=%0t | rst=%b | q=%b (%0d)", $time, rst, q, q);
      // Drive reset, release it away from a posedge clk, then let it count
    rst = 1'b1;
    #12;
    rst = 1'b0;
    #170;
    $display("-----------------------------------------------");
    $display("simulation end");
    $finish;
    
end

endmodule