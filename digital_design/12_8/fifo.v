module fifo #(
    parameter   WIDTH   =   8,
    parameter   DEPTH   =   16
) (
    input                   clk,
    input                   rst_n,
    input                   rd_en,
    input                   wr_en,
    input   [WIDTH - 1 : 0] d_in,
    output  [WIDTH - 1 : 0] d_out,
    output                  empty, 
                            full
);

    reg   [WIDTH         - 1 : 0]   FIFO [DEPTH - 1 : 0];
    
    reg   [$clog2(WIDTH) - 1 : 0]   wr_pointer;
    reg   [$clog2(WIDTH) - 1 : 0]   rd_pointer;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_pointer <= 0;
            rd_pointer <= 0;
        end
        else begin
            if (wr_en && !full) begin 
                FIFO [wr_pointer] <= d_in;
                wr_pointer        <= wr_pointer + 1;
            end 
            else if (rd_en && !empty) begin 
                d_out             <= FIFO [rd_pointer];
                rd_pointer        <= rd_pointer + 1;
            end 
            else begin
                
            end
        end
    end

    assign empty = wr_pointer       == rd_pointer;
    assign full  = (wr_pointer + 1) == rd_pointer

endmodule