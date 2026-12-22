module subractor_1bit(input a,b,bin, output diff,cout);
assign diff= a^b^bin;
assign cout = (~a & b) | (~(a ^ b) & bin);
endmodule
