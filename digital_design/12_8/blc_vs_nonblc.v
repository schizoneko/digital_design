module nonblc_vs_blc (
    input       clk,
    input       A,
    output reg  D
);
	
	reg 	B, C;

    // always @(A or B or C) begin
    //     B = A;
    //     C = B;
    //     D = C;
    // end

    // always @(A or B or C) begin
    //     B <= A;
    //     C <= B;
    //     D <= C;
    // end

    always @(posedge clk) begin
        B <= A;
        C <= B;
        D <= C;
    end

    // always @(clk) begin
    //     B = A;
    //     C = B;
    //     D = C;
    // end

endmodule