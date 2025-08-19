module sign_extend (
    input  [7:0]  offset,        // 8-bit offset term from EEPROM
    output [15:0] src1, src2     // 16-bit source busses to ALU
);

    assign src1 = { {8{offset[7]}}, offset }; // sign extend offset term
    
    assign src2 = 16'b0;
endmodule
