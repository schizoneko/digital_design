module register #(
    parameter   BIT_COUNT   =   16
) (
    input                            clk,
    input                            rst_n,
    input                            r_en,
    input                            w_en,
    input       [BIT_COUNT - 1 : 0]  data_in,
    output  reg [BIT_COUNT - 1 : 0]  data_out
);

    reg [BIT_COUNT-1:0] storage;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            storage <= 0;
        end else if (w_en) begin
            storage <= data_in;
        end
    end

    always @(*) begin
        if (r_en)
            data_out = storage;
        else
            data_out = 'bz; 
    end

endmodule