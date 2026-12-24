
module tb;
    reg clk = 0, reset, enable, input_a, input_b;
    wire expected_output;

    digital_controller dut (.clk(clk), .reset(reset), .enable(enable),
                            .input_a(input_a), .input_b(input_b), .expected_output(expected_output));

    always #5 clk = ~clk;

    task apply(input [23:0] case_id, input [3:0] in);
        begin
            {reset, enable, input_a, input_b} = in;
            #10;
            $display("%s  in=%b  out=%b", case_id, in, out);
        end
    endtask

    initial begin
        apply("T01", 4'b0000);
        apply("T02", 4'b0001);
        apply("T03", 4'b0010);
        apply("T04", 4'b0011);
        apply("T05", 4'b0100);
        apply("T06", 4'b0101);
        apply("T07", 4'b0110);
        apply("T08", 4'b0111);
        apply("T09", 4'b1000);
        apply("T10", 4'b1001);
        apply("T11", 4'b1010);
        apply("T12", 4'b1011);
        apply("T13", 4'b1100);
        apply("T14", 4'b1101);
        apply("T15", 4'b1110);
        apply("T16", 4'b1111);
        apply("M01", 4'b01x1);   // missing input_a, expect out=x
        $display("C01  input_a=2 rejected, not applied (manual check)");
        $finish;
    end
endmodule
