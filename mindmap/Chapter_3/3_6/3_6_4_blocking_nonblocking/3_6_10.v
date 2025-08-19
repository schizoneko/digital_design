module swap(output reg [15:0] out0, out1, 
            input  [15:0] in0, in1, 
            input         swap);

    reg [15:0] temp;

    always @(*) begin
        out0 = in0;
        out1 = in1;
        if (swap) begin
            temp = out0;
            out0 = out1;
            out1 = temp;
        end
    end
endmodule
