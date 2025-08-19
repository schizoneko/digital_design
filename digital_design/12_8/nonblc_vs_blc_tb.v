`timescale 1ns/1ps

module nonblc_vs_blc_tb;

    // Testbench signals
    reg  clk;
    reg  A;
    wire D;

    // DUT instance
    nonblc_vs_blc dut (
        .clk (clk),
        .A   (A),
        .D   (D)
    );

    // Clock: 10ns period (100 MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Stimulus for A
    initial begin
        A = 0;
        #12  A = 1;
        #8   A = 0;
        #15  A = 1;
        #10  A = 0;
        #20  A = 1;
        #10  A = 0;
        #30  $finish;
    end

    // Monitor console output
    initial begin
        $display(" time | clk A | D");
        $monitor("%5t |  %b   %b | %b", $time, clk, A, D);
    end

    // Waveform dump (cho Icarus/GTKWave)
    initial begin
        $dumpfile("nonblc_vs_blc_tb.vcd");
        $dumpvars(0, nonblc_vs_blc_tb);
    end

endmodule
