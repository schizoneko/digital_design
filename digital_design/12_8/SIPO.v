module serial_to_parallel #(
    parameter WIDTH = 8
)(
    input                   clk,
    input                   rst_n,
    input                   load,       
    input                   shift_en,    
    input                   serial_in,  
    output reg [WIDTH-1:0]  parallel_out,
    output reg              valid  
);


    reg [WIDTH             - 1 : 0] shift_reg;
    reg [$clog2(WIDTH + 1) - 1 : 0] bit_cnt;

    always @(posedge clk or negedge rst_n) begin
        if (~rst_n) begin
            shift_reg    <= {WIDTH{1'b0}};
            bit_cnt      <= 0;
            parallel_out <= {WIDTH{1'b0}};
            valid        <= 1'b0;
        end
        else begin
            if (load) begin
                shift_reg <= {WIDTH{1'b0}};
                bit_cnt   <= 0;
                valid     <= 1'b0;
            end
            else begin
                if (shift_en) begin
                    shift_reg <= {serial_in, shift_reg[WIDTH-1:1]};

                    if (bit_cnt == WIDTH-1) begin
                        parallel_out <= {serial_in, shift_reg[WIDTH-1:1]};
                        bit_cnt      <= 0;
                        valid        <= 1'b1;
                    end else begin
                        bit_cnt <= bit_cnt + 1'b1;
                        valid   <= 1'b0;
                    end
                end else begin
                    valid <= 1'b0;
                end
            end
        end
    end

endmodule
