`timescale 1ns/100ps
module tb_subractor_1bit;
reg a,b;
reg bin=1'b0;// here i am checking only bin=0. it works for bin=1 also.
wire diff,cout;
subractor_1bit uut (.a(a),.b(b),.bin(bin),.diff(diff),.cout(cout));
integer i,j;
initial begin
    $dumpfile("subractor_1bit.vcd");
    $dumpvars;
    $display("Simulation begin");
    $display("-----------------");
    for (i=0;i<2;i=i+1) begin
        for(j=0;j<2;j=j+1) begin
            a=i;
            b=j;
            #10;
            $display("time=%0t \t | a=%b \t | b=%b \t | diff=%b \t |cout=%b |",$time,a,b,diff,cout);
            //$display("---------------");
        end
    end
    $display("---------------------");
    $finish;
end
endmodule
