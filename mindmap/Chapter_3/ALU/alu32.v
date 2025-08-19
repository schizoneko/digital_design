module ALU_32 #(
    parameter op_size = 32
) (
    input [op_size - 1:0] opA, opB,
    input [4:0] shamt,
    input [4:0] opcode,

    output reg [op_size - 1:0] result,
    output reg carry_out,
    output reg zero,
    output reg overflow
);

    wire [op_size-1:0] add_res, sub_res, cmp_res, shift_left_res, shift_right_res;
    wire [2*op_size - 1:0] mul_res; 
    wire add_overflow, sub_overflow;

    adder add_inst (
        .opA(opA),
        .opB(opB),
        .res(add_res),
        .overflow(add_overflow)
    );

     subtractor sub_inst (
        .opA(opA),
        .opB(opB),
        .res(sub_res),
        .overflow(sub_overflow)
    );

    multiplier mul_inst (
        .opA(opA),
        .opB(opB),
        .res(mul_res)
    );

    comparator cmp_inst (
        .opA(opA),
        .opB(opB),
        .res(cmp_res),
        .zero(zero)
    );

    shift_left shift_left_inst (
        .opA(opA),
        .shamt(shamt),
        .res(shift_left_res)
    );

    shift_right shift_right_inst (
        .opA(opA),
        .shamt(shamt),
        .res(shift_right_res)
    );

    always @(*) begin
        case (opcode)
            5'b00000: begin  
                result = add_res;
                carry_out = add_overflow;
                overflow = add_overflow;
            end

            5'b00001: begin  
                result = sub_res;
                carry_out = sub_overflow;
                overflow = sub_overflow;
            end

            5'b00010: begin 
                result = mul_res[31:0];  
                carry_out = 0;           
                overflow = 0;            
            end

            5'b00011: begin  
                result = cmp_res;
                carry_out = 0; 
                overflow = 0;   
            end

            5'b00100: begin  
                result = shift_left_res;
                carry_out = 0;  
                overflow = 0;  
            end

            5'b00101: begin  
                result = shift_right_res;
                carry_out = 0;  
                overflow = 0;   
            end

            default: begin  
                result = 32'b0;
                carry_out = 0;
                overflow = 0;
            end
        endcase
    end

endmodule