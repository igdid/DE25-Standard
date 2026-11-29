// Минимальный автомат на Verilog-2001: IDLE -> RUN -> DONE -> IDLE.
module fsm_demo (
    input clk,
    input reset_n,
    input start,
    output done,
    output [1:0] state_code
);

    localparam [1:0] IDLE = 2'b00,
                       RUN  = 2'b01,
                       DONE = 2'b10;

    reg [1:0] state;
    reg [1:0] next_state;

    // Полная таблица переходов с безопасным default.
    always @* begin
        next_state = state;
        case (state)
            IDLE: if (start) next_state = RUN;
            RUN:             next_state = DONE;
            DONE:            next_state = IDLE;
            default:         next_state = IDLE;
        endcase
    end

    // Регистр состояния с асинхронным активным низким reset.
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            state <= IDLE;
        else
            state <= next_state;
    end

    assign done       = (state == DONE);
    assign state_code = state;

endmodule
