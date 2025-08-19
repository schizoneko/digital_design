module fa_rtl(
    input A, B, CI,
    output S, CO
);

    // continuous assignments
    assign S = A ^ B ^ CI;
    assign CO = (A & B) | (A & CI) | (CI & B);

endmodule