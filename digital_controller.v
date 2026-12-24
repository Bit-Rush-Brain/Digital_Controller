module digital_controller(
    input      clk, reset, enable, input_a, input_b,
    output reg expected_output
);
    // synchronous, active-high reset
    always @(posedge clk) begin
        if (reset)
            expected_output <= 1'b0;
        else
            expected_output <= enable & input_a & input_b;
    end
endmodule
