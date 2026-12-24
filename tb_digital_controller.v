`timescale 1ns / 1ps

module tb_digital_controller;

    // Testbench signals
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire observed_output;

    // Instantiate the Unit Under Test (UUT)
    digital_controller uut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .expected_output(observed_output)
    );

    initial begin
        $display("=== STARTING SIMULATION ===");
        $display("Time | rst en a b | observed_output | Test Description");
        $display("---------------------------------------------------------");

        // --- PART 1: Verify all 16 records from practice-data.csv ---
        // T01 to T04: reset=0, enable=0
        reset=0; enable=0; input_a=0; input_b=0; #10;
        $display("%4t |  %b  %b  %b %b |        %b        | T01 (Expected: 0)", $time, reset, enable, input_a, input_b, observed_output);

        reset=0; enable=0; input_a=0; input_b=1; #10;
        reset=0; enable=0; input_a=1; input_b=0; #10;
        reset=0; enable=0; input_a=1; input_b=1; #10;

        // T05 to T08: reset=0, enable=1
        reset=0; enable=1; input_a=0; input_b=0; #10;
        reset=0; enable=1; input_a=0; input_b=1; #10;
        reset=0; enable=1; input_a=1; input_b=0; #10;
        reset=0; enable=1; input_a=1; input_b=1; #10;
        $display("%4t |  %b  %b  %b %b |        %b        | T08 Normal Input (Expected: 1)", $time, reset, enable, input_a, input_b, observed_output);

        // T09 to T16: reset=1
        reset=1; enable=0; input_a=0; input_b=0; #10;
        reset=1; enable=1; input_a=1; input_b=1; #10;
        $display("%4t |  %b  %b  %b %b |        %b        | T16 Reset Active (Expected: 0)", $time, reset, enable, input_a, input_b, observed_output);

        // --- PART 2: Required Edge & Constraint Validation Cases ---
        // Case V02: Missing or empty input (represented as unknown 'x' in Verilog)
        reset=0; enable=1; input_a=1; input_b=1'bx; #10;
        $display("%4t |  %b  %b  %b %b |        %b        | Missing/Unknown Input (Expected: x)", $time, reset, enable, input_a, input_b, observed_output);

        // Case V03: Constraint violation (Both reset=1 and enable=1 simultaneously; reset must dominate)
        reset=1; enable=1; input_a=1; input_b=1; #10;
        $display("%4t |  %b  %b  %b %b |        %b        | Constraint Violation rst=1 & en=1 (Expected: 0)", $time, reset, enable, input_a, input_b, observed_output);

        $display("=== SIMULATION COMPLETE ===");
        $finish;
    end

endmodule
