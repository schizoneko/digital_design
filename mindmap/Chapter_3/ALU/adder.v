module adder(
    input [31:0] A, B,
    output [31:0] Sum,
    output Cout
);

    assign {Cout, Sum} = A + B; 

endmodule