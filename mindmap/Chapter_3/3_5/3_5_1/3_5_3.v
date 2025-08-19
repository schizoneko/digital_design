module adder(
    input [31:0] src1, src2,
    input c_in,
    output [31:0] Sum,
    output Cout
);

    assign {Cout, Sum} = src1 + src2 + c_in; 

endmodule