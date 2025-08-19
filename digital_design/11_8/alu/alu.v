module alu #(
    parameter OPCODE_SIZE  = 2,
    parameter OP_SIZE       = 4
) (
    input       [OP_SIZE      - 1:0]    opA, opB,
    input       [OPCODE_SIZE  - 1:0]    opcode,
    input                               Cin,
    input                               sel_not,

    output reg  [OP_SIZE      - 1:0]    result,
    output reg                          carry_out
);

    wire [OP_SIZE - 1 : 0] add_res, sub_res;
    wire add_overflow, sub_overflow;

    adder add_inst (
        .opA(opA),
        .opB(opB),
        .Cin(Cin),
        .res(add_res),
        .overflow(add_overflow)
    );

    subtractor sub_inst (
        .opA(opA),
        .opB(opB),
        .res(sub_res),
        .sign(sub_overflow)
    );

    always @(*) begin
        case (opcode)
            2'b00: begin  
                result      = add_res;
                carry_out   = add_overflow;
            end

            2'b01: begin  
                result      = sub_res;
                carry_out   = sub_overflow;
            end

            2'b10: begin 
                result = sel_not ? (~opA) : (~opB);
                carry_out   = 0;
            end

            2'b11: begin
                result = opA & opB;
                carry_out   = 0;
            end

            default: begin  
                result      = 4'b0;
                carry_out   = 0;
            end
        endcase
    end

endmodule