module C_2_4_decoder_with_enable(
    input [1:0]A,
    input E_n,
    output [3:0]D
);

    assign D = {4{~E_n}} & ((A == 2'b00) ? 4'b0001 : 
                            (A == 2'b01) ? 4'b0010 :
                            (A == 2'b10) ? 4'b0100 :
                            (A == 2'b11) ? 4'b1000 :
                                           4'bxxx);

endmodule //Dataflow

module C_4_16_decoder_with_enable(
    input [3:0]A,
    input E_n,
    output [15:0]D
);

    wire [3:0]S;
    wire [3:0]S_n;

    C_2_4_decoder_with_enable DE (A[3:2], E_n, S);
    not N0 (S_n, S);
    C_2_4_decoder_with_enable DE0 (A[1:0], S_n[0], D[3:0]);
    C_2_4_decoder_with_enable DE1 (A[1:0], S_n[1], D[7:4]);
    C_2_4_decoder_with_enable DE2 (A[1:0], S_n[2], D[11:8]);
    C_2_4_decoder_with_enable DE3 (A[1:0], S_n[3], D[15:12]);

endmodule