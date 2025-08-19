module subtractor (
    input [31:0] A, B,
    output [31:0] Diff
);

    assign Diff = A - B;

endmodule