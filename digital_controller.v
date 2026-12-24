module digital_controller(
    input      clk, reset, enable, input_a, input_b,
    output reg out
);
    // synchronous, active-high reset
    always @(posedge clk) begin
        if (reset)
            out <= 1'b0;
        else
            out <= enable & input_a & input_b;
    end
endmodule
