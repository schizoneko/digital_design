module adder (
    input  [3:0] opA,
    input  [3:0] opB,
    input        Cin,
    output [3:0] res,
    output       overflow
);
    wire c1, c2, c3;

    fa_1b fa0 (.a(opA[0]), .b(opB[0]), .cin(Cin), .sum(res[0]), .cout(c1));
    fa_1b fa1 (.a(opA[1]), .b(opB[1]), .cin(c1),  .sum(res[1]), .cout(c2));
    fa_1b fa2 (.a(opA[2]), .b(opB[2]), .cin(c2),  .sum(res[2]), .cout(c3));
    fa_1b fa3 (.a(opA[3]), .b(opB[3]), .cin(c3),  .sum(res[3]), .cout(overflow));
endmodule
