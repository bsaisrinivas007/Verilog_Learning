// using subractor_1bit to get subractor 4bit

module subractor_4bit(input bin,input [3:0]a, b,output [3:0]diff, output cout);

    wire c1,c2,c3;
    subractor_1bit s1 (.a(a[0]), .b(b[0]), .bin(bin), .diff(diff[0]), .cout(c1));
    subractor_1bit s2 (.a(a[1]), .b(b[1]), .bin(c1),  .diff(diff[1]), .cout(c2));
    subractor_1bit s3 (.a(a[2]), .b(b[2]), .bin(c2),  .diff(diff[2]), .cout(c3));
    subractor_1bit s4 (.a(a[3]), .b(b[3]), .bin(c3),  .diff(diff[3]), .cout(cout));


endmodule