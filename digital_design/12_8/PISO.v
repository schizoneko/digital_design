module parallel_to_serial #(
    parameter WIDTH     = 8
)(
    input                   clk,
    input                   rst_n,
    input                   load,           
    input                   shift_en,       
    input                   dir,
    input   [WIDTH - 1 : 0] parallel_in,    
    output                  serial_out      
);

    parameter all_one = {WIDTH{1'b1}};

    reg [WIDTH           - 1 : 0] shift_reg;
    reg [$clog2(WIDTH+1) - 1 : 0] bit_count;
    

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            shift_reg <= all_one;
            bit_count <= 0;
        end
        else begin
            if (load) begin
                shift_reg <= parallel_in;
                bit_count <= 0;    
            end
            else begin 
                if (shift_en) begin
                    if (dir) begin 
                        shift_reg <= {shift_reg[WIDTH-2:0], 1'b1};
                    end
                    else begin  
                        shift_reg <= {1'b1, shift_reg[WIDTH-1:1]};
                    end
                    bit_count <= bit_count + 1;
                end
                else begin 
                    shift_reg <= shift_reg;
                    bit_count <= bit_count;
                end
            end           
        end
    end

    assign serial_out = dir ? shift_reg[WIDTH-1] : shift_reg[0];

endmodule
