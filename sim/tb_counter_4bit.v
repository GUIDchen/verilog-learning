`timescale 1ns / 1ps

module tb_counter_4bit;

    reg        clk;
    reg        rst_n;
    reg        en;
    wire [3:0] count;

    // 实例化被测模块
    counter_4bit uut (
        .clk(clk),
        .rst_n(rst_n),
        .en(en),
        .count(count)
    );

    // 生成时钟：周期 20ns (50MHz)
    initial clk = 0;
    always #10 clk = ~clk;

    // 生成波形文件
    initial begin
        $dumpfile("waveform_counter_4bit.vcd");
        $dumpvars(0, tb_counter_4bit);
    end

    // 测试激励
    initial begin
        $display("================================");
        $display("      4位计数器仿真测试");
        $display("================================");
        $display("Time\t | rst_n | en | count");
        $display("--------------------------------");

        // 初始状态：复位
        rst_n = 0; en = 0;
        #25;
        $display("%0t\t | %b     | %b  | %d", $time, rst_n, en, count);

        // 释放复位，但不使能
        rst_n = 1; en = 0;
        #40;
        $display("%0t\t | %b     | %b  | %d", $time, rst_n, en, count);

        // 使能计数
        en = 1;
        #100;
        $display("%0t\t | %b     | %b  | %d", $time, rst_n, en, count);

        // 暂停计数
        en = 0;
        #40;
        $display("%0t\t | %b     | %b  | %d", $time, rst_n, en, count);

        // 再次计数
        en = 1;
        #80;
        $display("%0t\t | %b     | %b  | %d", $time, rst_n, en, count);

        // 复位
        rst_n = 0;
        #30;
        $display("%0t\t | %b     | %b  | %d", $time, rst_n, en, count);

        $display("================================");
        $display("      仿真结束");
        $display("================================");
        $finish;
    end

endmodule