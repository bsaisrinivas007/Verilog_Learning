`timescale 1ns/10ps

module tb_subractor_4bit;
    reg        bin;
    reg  [3:0] a, b;
    wire [3:0] diff;
    wire       cout;

    integer i, j, k;
    integer errors;
    reg [4:0] expected;

    subractor_4bit uut (
        .bin(bin),
        .a(a),
        .b(b),
        .diff(diff),
        .cout(cout)
    );

    initial begin
        $dumpfile("subractor_4bit.vcd");
        $dumpvars(0, tb_subractor_4bit);

        errors = 0;

        for (k = 0; k < 2; k = k + 1) begin
            for (i = 0; i < 16; i = i + 1) begin
                for (j = 0; j < 16; j = j + 1) begin
                    bin = k[0];
                    a   = i[3:0];
                    b   = j[3:0];
                    #5;

                    expected = {1'b0, a} - {1'b0, b} - {4'b0000, bin};

                    if ({cout, diff} !== expected) begin
                        $display("FAIL @ %0t | a=%b b=%b bin=%b | got cout=%b diff=%b | exp cout=%b diff=%b",
                                 $time, a, b, bin, cout, diff, expected[4], expected[3:0]);
                        errors = errors + 1;
                    end
                end
            end
        end

        if (errors == 0)
            $display("PASS: All 512 combinations matched!");
        else
            $display("FAIL: %0d mismatch(es) found.", errors);

        $finish;
    end
endmodule
