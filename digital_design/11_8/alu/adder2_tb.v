`timescale 1ns/100ps

module adder4bit_tb;
    reg  [3:0] a;
    reg  [3:0] b;
    reg        c;
    wire [3:0] sum;
    wire       c_out;

    // Instantiate DUT
    adder4bit dut (
        .sum(sum),
        .c_out(c_out),
        .a(a),
        .b(b),
        .c(c)
    );

    // Tạo stimulus ngẫu nhiên
    initial begin

        // Chạy 20 vector test random
        repeat (20) begin
            a = $random % 16;    // random 0..15
            b = $random % 16;    // random 0..15
            c = $random % 2;     // random 0..1
            #10;                 
        end

        $stop;
    end
endmodule
