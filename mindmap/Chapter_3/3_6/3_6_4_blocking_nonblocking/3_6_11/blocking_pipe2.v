module blocking_pipe(clk, d, q1, q2, q3);

    input clk, d;
    output q1, q2, q3;
    reg q1, q2, q3;

    always @(posedge clk) begin
        q1 <= d;
        q2 <= q1;
        q3 <= q2;
    end
endmodule
