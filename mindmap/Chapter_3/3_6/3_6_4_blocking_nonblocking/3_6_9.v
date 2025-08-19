module swap(output reg out0, out1, input rst, clk);

    always @(posedge clk) begin
        if (rst) begin
            out0 <= 1'b0;
            out1 <= 1'b1;
        end
        else begin
            out0 <= out1;
            out1 <= out0;
        end
    end
endmodule
