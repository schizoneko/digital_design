module dff_no_reset (
    input       clk,   
    input       d,     
    output reg  q      
);
    always @(posedge clk) begin
        q <= d;        
    end
endmodule
