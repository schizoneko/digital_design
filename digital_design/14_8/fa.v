module adder #(
    parameter n = 8
) (
    input   [n-1:0] a, b,
    input           cin,
    output  [n-1:0] s,
    output          cout
);

    wire [n-1:0] wire_co;

    fulladder fa[n-1:0](
        .a      (a),
        .b      (a),
        .ci     ({co[n-1:0],cin}),
        .co     (co),
        .s      (s),
    )

    assign cout <= co[n-1];

endmodule