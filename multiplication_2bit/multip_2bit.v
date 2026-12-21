// Code your testbench here
// or browse Examples
module half_adder_1bit_a(input a,b,output s,c);
  assign s=a^b;
  assign c=a&b;
endmodule

module multip_2bit(input [1:0]a,input [1:0]b,output [3:0]product);
  
  wire w1,w2,w3,w4;
  
  and g1 (w1,a[0],b[0]);
  and g2 (w2,a[1],b[0]);
  and g3 (w3,a[0],b[1]);
  and g4 (w4,a[1],b[1]);
  // also you can write 4 assign statements directly!!! 
  // i thought this version looks understandable
  wire s1,c1,s2,c2;
  
  half_adder_1bit_a b1(.a(w2),.b(w3),.s(s1),.c(c1));
  half_adder_1bit_a b2(.a(w4),.b(c1),.s(s2),.c(c2));
  
  assign product ={c2,s2,s1,w1};
  
endmodule