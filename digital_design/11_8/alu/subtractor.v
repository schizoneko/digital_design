module subtractor #(
    parameter OP_SIZE = 4
) (
    input   [OP_SIZE - 1 : 0]   opA, opB,
    output  [OP_SIZE - 1 : 0]   res,
    output                      sign
);
    wire    [OP_SIZE - 1 : 0]   opB_inv = ~opB;
    wire                        Cout;

    adder u_adder_sub (
        .opA        (opA),
        .opB        (opB_inv),
        .Cin        (1'b1),   
        .res        (res),
        .overflow   (Cout)
    );

    assign sign = ~Cout; 
endmodule
