module shift_reg (
    input        clk,
    input        rst_n,
    input        load,      // 1: 并行加载, 0: 移位
    input        dir,       // 1: 左移, 0: 右移
    input  [7:0] data_in,   // 并行输入
    input        s_in,      // 串行输入
    output [7:0] data_out
);

    reg [7:0] reg_data;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            reg_data <= 8'b0000_0000;
        else if (load)
            reg_data <= data_in;
        else if (dir)
            reg_data <= {reg_data[6:0], s_in};  // 左移
        else
            reg_data <= {s_in, reg_data[7:1]};  // 右移
    end

    assign data_out = reg_data;

endmodule