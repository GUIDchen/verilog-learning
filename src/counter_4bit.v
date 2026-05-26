module counter_4bit (
    input        clk,      // 时钟
    input        rst_n,    // 低电平复位
    input        en,       // 计数使能
    output [3:0] count     // 4位计数值
);

    reg [3:0] count_reg;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            count_reg <= 4'b0000;
        else if (en)
            count_reg <= count_reg + 1'b1;
    end

    assign count = count_reg;

endmodule