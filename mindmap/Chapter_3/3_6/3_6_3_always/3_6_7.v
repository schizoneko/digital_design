module counter (
    input up, down,
    input clk, rst_n,
    output reg [7:0] cnt
);

    always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        cnt <= 0;
    else if (up)
        cnt <= cnt + 1;
    else if (down)
        cnt <= cnt - 1;
    else 
        cnt <= cnt;
    end
    
endmodule