module d_ff (
    input       D; 
    input       clk; 
    input       rst_n;
    output reg  Q; 
);

    always @(posedge clk or negedge rst_n) 
    begin
        if(~rst_n)
            Q <= 1'b0; 
        else 
            Q <= D; 
    end 
endmodule 