module comparator (
    input [31:0] A, B,      
    output [31:0] Res,           
    output Zero                  
);
    assign Res = (A == B) ? 32'b1 : 32'b0;  
    assign Zero = (A == B);   
endmodule
