module clock_gen (output reg clock);

    initial
        clock = 1'b0;  // must initialize in initial block

    always           // no trigger list for this always
        #10 clock = ~clock; // always will re-evaluate when
                            // last <LHS> assignment completes
endmodule
