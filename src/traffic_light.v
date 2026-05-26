module traffic_light (
    input        clk,
    input        rst_n,
    output [2:0] light      // 3位: 红(100), 黄(010), 绿(001)
);

    // 状态编码
    localparam RED    = 2'b00;
    localparam GREEN  = 2'b01;
    localparam YELLOW = 2'b10;

    reg [1:0] state, next_state;
    reg [4:0] counter;     // 计数器，用于状态持续时间

    // 状态持续时间 (假设时钟周期20ns)
    localparam RED_TIME    = 5'd25;    // 500ns
    localparam GREEN_TIME  = 5'd15;    // 300ns
    localparam YELLOW_TIME = 5'd5;     // 100ns

    // 状态寄存器
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= RED;
            counter <= 5'd0;
        end else begin
            if (counter == 0) begin
                state <= next_state;
                case (next_state)
                    RED:    counter <= RED_TIME;
                    GREEN:  counter <= GREEN_TIME;
                    YELLOW: counter <= YELLOW_TIME;
                endcase
            end else begin
                counter <= counter - 1'b1;
            end
        end
    end

    // 次态逻辑
    always @(*) begin
        case (state)
            RED:    next_state = GREEN;
            GREEN:  next_state = YELLOW;
            YELLOW: next_state = RED;
            default: next_state = RED;
        endcase
    end

    // 输出逻辑
    assign light = (state == RED)    ? 3'b100 :
                   (state == GREEN)  ? 3'b001 :
                   (state == YELLOW) ? 3'b010 : 3'b100;

endmodule