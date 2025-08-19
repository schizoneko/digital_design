`timescale 1ns/100ps   // time_unit / time_precision

module adder4bit_tb;
    reg [9:0] stim;    // inputs to DUT are regs - dùng reg để có thể thay đổi trong vòng lặp
                       // stim có nhiều hơn 1 bit so với số bit đầu vào
    wire [3:0] S;      // outputs of DUT are wires
    wire       C4;

    // instantiate DUT
    adder4bit dut (
        .sum(S),
        .c_out(C4),
        .a(stim[8:5]),
        .b(stim[4:1]),
        .c(stim[0])
    );

    // stimulus generation
    initial begin
        for (stim = 0; stim < 512; stim = stim + 1)
            #10;
        #10 $stop;
    end
endmodule
