`timescale 1ns/1ps

module tb_ALU_4bit_circ;
    reg  [3:0] A, B;
    reg  [1:0] mode, sel;
    reg        cin;
    wire [4:0] y;

    // Instantiate Device Under Test (DUT)
    ALU_4bit_circ dut (
        .A(A),
        .B(B),
        .mode(mode),
        .sel(sel),
        .cin(cin),
        .y(y)
    );

    integer m, s;
    reg [4:0] expected;

    initial begin
        // Setup VCD waveform dump for GTKWave
        $dumpfile("alu_4bit.vcd");
        $dumpvars(0, tb_ALU_4bit_circ);

        // Initialize test operands
        A   = 4'b1010; // 10 in decimal
        B   = 4'b0011; // 3 in decimal
        cin = 1'b0;

        $display("Time | Mode | Sel |   A  |   B  | Cin |   y   | Expected | Status");
        $display("------------------------------------------------------------------");

        // Loop through all 4 modes and 4 sel values (16 cases total)
        for (m = 0; m < 4; m = m + 1) begin
            for (s = 0; s < 4; s = s + 1) begin
                mode = m[1:0];
                sel  = s[1:0];
                #10; // Wait 10ns for combinational logic to settle

                // Calculate expected output for self-checking
                case (mode)
                    2'b00: begin // Arithmetic
                        case (sel)
                            2'b00: expected = A + B + cin;
                            2'b01: expected = A - B - cin;
                            2'b10: expected = A + 4'b0001 + cin;
                            2'b11: expected = B + 4'b0001 + cin;
                        endcase
                    end
                    2'b01: begin // Logical
                        case (sel)
                            2'b00: expected = {1'b0, A | B};
                            2'b01: expected = {1'b0, A & B};
                            2'b10: expected = {1'b0, A ^ B};
                            2'b11: expected = {1'b0, ~A};
                        endcase
                    end
                    2'b10: begin // Shift
                        case (sel)
                            2'b00: expected = {1'b0, A << 1};
                            2'b01: expected = {1'b0, A >> 1};
                            2'b10: expected = {1'b0, B << 1};
                            2'b11: expected = {1'b0, B >> 1};
                        endcase
                    end
                    2'b11: expected = {1'b0, A}; // Pass A
                endcase

                // Display result and check pass/fail
                if (y === expected)
                    $display("%4t |  %b  |  %b | %b | %b |  %b  | %b |  %b  | PASS",
                             $time, mode, sel, A, B, cin, y, expected);
                else
                    $display("%4t |  %b  |  %b | %b | %b |  %b  | %b |  %b  | FAIL",
                             $time, mode, sel, A, B, cin, y, expected);
            end
        end

        // Test one extra arithmetic case with cin = 1
        cin  = 1'b1;
        mode = 2'b00;
        sel  = 2'b00;
        #10;
        expected = A + B + cin;
        $display("------------------------------------------------------------------");
        $display("%4t |  %b  |  %b | %b | %b |  %b  | %b |  %b  | %s (cin=1 test)",
                 $time, mode, sel, A, B, cin, y, expected, (y === expected) ? "PASS" : "FAIL");

        $finish;
    end
endmodule
