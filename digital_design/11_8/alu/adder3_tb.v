`timescale 1ns/10ps

`include "adder4bit.v"

module tb;

    parameter VEC_NUM = 512;  // 16*16*2 

    // ==== DUT I/O ====
    reg  [3:0] a, b;
    reg        c;
    wire [3:0] y_sum;
    wire       y_cout;

    // pattern: {a[3:0], b[3:0], c} => 9 bit
    // golden : {sum[3:0], cout}    => 5 bit
    reg  [8:0] pattern [0:VEC_NUM-1];
    reg  [4:0] golden  [0:VEC_NUM-1];

    // Biến tạm để so sánh
    reg  [3:0] exp_sum;
    reg        exp_cout;

    integer i;
    integer err;

    // ==== DUT ====
    adder4bit dut (
        .sum  (y_sum),
        .c_out(y_cout),
        .a    (a),
        .b    (b),
        .c    (c)
    );

    // ==== ĐỌC FILE ====
    initial begin
        $readmemh("pattern.hex", pattern);
        $readmemh("golden.hex", golden);
    end

    // ==== MAIN ====
    initial begin
        err = 0;

        for (i = 0; i < VEC_NUM; i = i + 1) begin
            a = pattern[i][8:5];
            b = pattern[i][4:1];
            c = pattern[i][0];

            // Unpack expected output
            exp_sum  = golden[i][4:1];
            exp_cout = golden[i][0];

            // Chờ ổn định tổ hợp
            #1;

            if ( (y_sum  !== exp_sum) || (y_cout !== exp_cout) ) begin
                err = err + 1;
                $display("[NG] Vec %0d | a=%0d(0x%0h) b=%0d(0x%0h) c=%0d  => DUT sum=%0d(0x%0h) cout=%0d | EXP sum=%0d(0x%0h) cout=%0d",
                         i, a, a, b, b, c,
                         y_sum, y_sum, y_cout,
                         exp_sum, exp_sum, exp_cout);
            end
            else begin
                $display("[OK] Vec %0d | a=%0d b=%0d c=%0d -> sum=%0d cout=%0d",
                         i, a, b, c, y_sum, y_cout);
            end
        end

        // ==== TỔNG KẾT ====
        if (err == 0) begin
            $display("        ****************************               ");
            $display("        **                        **       |\\__||  ");
            $display("        **  Congratulations !!    **      / O.O  | ");
            $display("        **                        **    /_____   | ");
            $display("        **  SIMULATION PASS !!    **   /^ ^ ^ \\  |");
            $display("        **                        **  |^ ^ ^ ^ |w| ");
            $display("        ****************************   \\m___m__|_|");
            $display("\n");
        end
        else begin
            $display("        ****************************               ");
            $display("        **                        **       |\\__||  ");
            $display("        **  OOPS!!                **      / X,X  | ");
            $display("        **                        **    /_____   | ");
            $display("        **  SIMULATION Failed!!   **   /^ ^ ^ \\  |");
            $display("        **                        **  |^ ^ ^ ^ |w| ");
            $display("        ****************************   \\m___m__|_|");
            $display("         Totally has %0d errors                     ", err); 
            $display("\n");
        end

        $finish;
    end

endmodule
