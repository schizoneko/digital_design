module fa_bhv (
    input A, B, CI,
    output reg S, CO
);
      // assignment made in an always block
        // must be made to registers
    // use procedure assignments
    always @(A or B or CI)
    begin
        S = A ^ B ^ CI;
        CO = (A & B) | (A & CI) | (CI & B);
    end

endmodule

