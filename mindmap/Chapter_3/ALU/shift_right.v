module shift_left (
    input [31:0] A,
    input [4:0] shamt,
    output [31:0] Res
);

    assign Res = A >> shamt;

endmodule