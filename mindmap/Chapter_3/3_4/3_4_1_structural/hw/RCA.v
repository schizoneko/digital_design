module RCA_16bit (
    input [15:0] A, B,    
    input Cin,           
    output [15:0] Sum,    
    output Cout      
);

    wire [15:0] C;      

    // full_adder FA0 (A[0], B[0], Cin, Sum[0], C[0]);
    // full_adder FA1 (A[1], B[1], C[0], Sum[1], C[1]);
    // full_adder FA2 (A[2], B[2], C[1], Sum[2], C[2]);
    // full_adder FA3 (A[3], B[3], C[2], Sum[3], C[3]);
    // full_adder FA4 (A[4], B[4], C[3], Sum[4], C[4]);
    // full_adder FA5 (A[5], B[5], C[4], Sum[5], C[5]);
    // full_adder FA6 (A[6], B[6], C[5], Sum[6], C[6]);
    // full_adder FA7 (A[7], B[7], C[6], Sum[7], C[7]);
    // full_adder FA8 (A[8], B[8], C[7], Sum[8], C[8]);
    // full_adder FA9 (A[9], B[9], C[8], Sum[9], C[9]);
    // full_adder FA10 (A[10], B[10], C[9], Sum[10], C[10]);
    // full_adder FA11 (A[11], B[11], C[10], Sum[11], C[11]);
    // full_adder FA12 (A[12], B[12], C[11], Sum[12], C[12]);
    // full_adder FA13 (A[13], B[13], C[12], Sum[13], C[13]);
    // full_adder FA14 (A[14], B[14], C[13], Sum[14], C[14]);
    // full_adder FA15 (A[15], B[15], C[14], Sum[15], Cout);

    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin: FA
            if (i == 0)
                full_adder FA_inst (A[i], B[i], Cin, Sum[i], C[i]);
            else
                full_adder FA14 (A[i], B[i], C[i - 1], Sum[i], C[i]);
        end
    endgenerate

    assign Cout = C[15];

endmodule
