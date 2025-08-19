module equality_operators();

    initial begin
        // Case Equality
        $display("4'bx001 === 4'bx001 = %b", (4'bx001 === 4'bx001));
        $display("4'bx001 === 4'b0011 = %b", (4'bx001 === 4'b0011));
        $display("4'bz001 === 4'bz001 = %b", (4'bz001 === 4'bz001));
        $display("4'bz001 === 4'b0011 = %b", (4'bz001 === 4'b0011));

        // Case Inequality
        $display("4'bx001 !== 4'bx001 = %b", (4'bx001 !== 4'bx001));
        $display("4'bx001 !== 4'b0011 = %b", (4'bx001 !== 4'b0011));

        // Logical Equality
        $display("5 == 10 = %b", (5 == 10));
        $display("5 == 5  = %b", (5 == 5));

        // Logical Inequality
        $display("5 != 5  = %b", (5 != 5));
        $display("5 != 6  = %b", (5 != 6));

        #10 $finish;
    end

endmodule
