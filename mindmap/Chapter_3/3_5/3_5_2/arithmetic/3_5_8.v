module shift_operators();

    initial begin
        // Left Shift
        $display("4'b1001 << 1 = %b", (4'b1001 << 1));
        $display("4'b1001 << 2 = %b", (4'b1001 << 2));
        $display("4'b1011 << 1 = %b", (4'b1011 << 1));

        // Right Shift
        $display("4'b1001 >> 1 = %b", (4'b1001 >> 1));
        $display("4'b1001 >> 2 = %b", (4'b1001 >> 2));
        $display("4'b1011 >> 1 = %b", (4'b1011 >> 1));

        #10 $finish;
    end

endmodule
