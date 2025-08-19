module alu_top #(
    parameter OPCODE_SIZE  = 2,
    parameter OP_SIZE       = 4
) (
    input       [OP_SIZE      - 1:0]    opA, opB,
    input       [OPCODE_SIZE  - 1:0]    opcode,
    input                               Cin,
    input                               sel_not,

    output      [6:0]                   led0,
    output      [6:0]                   led1,
    output      [6:0]                   led2,
    output      [6:0]                   led3
);

    wire  [OP_SIZE      - 1:0]    result;
    wire                          carry_out;

    alu u_alu (
        .opA(opA),
        .opB(opB),
        .opcode(opcode),
        .Cin(Cin),
        .sel_not(sel_not),
        .result(result),
        .carry_out(carry_out)
    );

    // bcd_to_led u_led_units (.bcd(result),               .led(led0));
    // bcd_to_led u_led_tens  (.bcd({3'b000, carry_out}),  .led(led1));
    // bcd_to_led u_led_A     (.bcd(opA),                  .led(led2));
    // bcd_to_led u_led_B     (.bcd(opB),                  .led(led3));

endmodule