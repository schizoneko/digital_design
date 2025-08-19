module control #(
    parameter STATE_CNT = 4,
    parameter BIT_CNT   = 4
) (
    input clk, 
    input rst_n,
    input start,
    input [3:0] data,
    output start_cnt,
    output cnt_done,
    output out_data,
    output ack
);

    parameter idle    = 2'b00;
    parameter loading = 2'b01;
    parameter waiting = 2'b10;
    parameter stop    = 2'b11;

    reg [BIT_CNT   - 1 : 0] cnt;
    reg [STATE_CNT - 1 : 0] state, next_state;

    always @(state)
        begin: Control_Logic

            case (state)    
                begin:
                idle: 
                    begin
                        if (start)
                            next_state <= load;
                        else 
                            next_state <= idle;
                    end

                load:
                    begin 
                        if (cnt != data)
                            cnt <= cnt + 1;
                    end

                end
            endcase 
        end

endmodule

module counter (
    input clk, 
    input rst_n,
    input start_cnt,
    input [3:0] data,
    output cnt_done
);

endmodule

module seq_diagram (
    input clk, 
    input rst_n,
    input [3:0] data,
    output ack
);


    wire out_data, start_cnt, cnt_done;

    control cu(
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .start_cnt(start_cnt),
        .cnt_done(cnt_done),
        .data(data),
        .out_data(out_data),
        .ack(ack)
    );

    counter cnt(
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .start_cnt(start_cnt),
        .data(data),
        .cnt_done(cnt_done)
    );

    always @(posedge clk or negedge rst_n) 
        begin: State_Transitions
            if (~rst_n) 
                state   <=  idle;
            else 
                state   <=  next_state;
        end

    

endmodule