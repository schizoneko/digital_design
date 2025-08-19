module shift_reg #(
    parameter BIT_cOUNT = 8
) (
    input                           clk,
    input                           rst_n,
    input                           shift_en,
    input                           dir,
    input                           d_in,
    output  reg [BIT_cOUNT - 1 : 0] d_out
);

    always @(posedge clk or negedge rst_n) begin
        if (~rst_n) begin
            d_out <= 0;
        end
        else begin 
            if (shift_en) begin
                case (dir)
                    1'b0: begin
                        d_out <= {d_out[BIT_COUNT - 2 : 0], d};
                    end
                    1'b1: begin
                        d_out <= {d, d_out[BIT_COUNT - 1 : 1]};
                    end
                    default: 
                        d_out <= {d_out[BIT_COUNT - 2 : 0], d};
                endcase
            end
            else begin
                d_out <= d_out;
            end
        end
    end

endmodule