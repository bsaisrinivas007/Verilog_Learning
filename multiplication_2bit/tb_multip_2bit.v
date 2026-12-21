// Code your design here
`timescale 1ns/100ps
module tb_multip_2bit;
  
  reg [1:0]a,b;
  wire [3:0] prod;
  multip_2bit uut (
    .a(a),
    .b(b),
    .product(prod)
  );
    integer i,j;
    initial begin
      
      $dumpfile("multip_bit.vcd");
      $dumpvars;
      $display("Silumation start");
      $display("----------------------------");
      for (i=0;i<4;i=i+1) begin
        for (j=0;j<4;j=j+1) begin
          
          a=i;
          b=j;
          #10;
          $display("t=%0t \t| a=%b (%0d) \t| b=%b (%0d) \t| prod=%b (%0d)",
                         $time, a, a, b, b, prod, prod);
          
        end
      end
    
      $display("-------------------------------");
      $display("Simulation end!");
    end  
      
      endmodule