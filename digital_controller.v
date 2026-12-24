// Module: digital_controller
// Description: Small synthesizable gated AND logic module with active-high reset and enable.

module digital_controller (
    input  wire reset,           // Active-high reset (1 = force output to 0)
    input  wire enable,          // Active-high enable (1 = allow operation)
    input  wire input_a,         // 1-bit logic input A
    input  wire input_b,         // 1-bit logic input B
    output reg  expected_output  // 1-bit logic output
);

    // Combinational logic block
    always @(*) begin
        if (reset == 1'b1) begin
            expected_output = 1'b0;
        end else if (enable == 1'b1) begin
            expected_output = input_a & input_b;
        end else begin
            expected_output = 1'b0;
        end
    end

endmodule
