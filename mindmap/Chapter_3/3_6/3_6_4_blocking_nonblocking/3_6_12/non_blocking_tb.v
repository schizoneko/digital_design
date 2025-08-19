module test_nonblocking_comb;
    reg a, b, c, d;
    wire z;

    nonblocking_comb nonblocking_comb_dut(z, a, b, c, d);

    initial $monitor("%g z=%b, a=%b, b=%b, c=%b, d=%b", $time, z, a, b, c, d);

    initial begin
        #0  a = 0;
        #0  b = 1;
        #0  c = 0;
        #0  d = 1;
        #5  a = 1;
        #5  c = 1;
        #5  b = 0;
        #5  d = 0;
    end
endmodule
