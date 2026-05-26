`timescale 1ns / 1ps
//`include "../src/and_gate.v"   // 添加这行

module tb_and_gate;

    // 测试信号
    reg  a;
    reg  b;
    wire y;

    // 实例化被测模块
    and_gate uut (
        .a(a),
        .b(b),
        .y(y)
    );

    // 生成波形文件（供 WaveTrace 查看）
    initial begin
        $dumpfile("waveform_and_gate.vcd");
        $dumpvars(0, tb_and_gate);
    end

    // 测试激励 + 打印结果
    initial begin
        $display("============================");
        $display("     开始仿真测试");
        $display("============================");
        $display("Time\t | a | b | y");
        $display("----------------------------");

        // 遍历所有输入组合
        a = 0; b = 0; #10;
        $display("%0t\t | %b | %b | %b", $time, a, b, y);

        a = 0; b = 1; #10;
        $display("%0t\t | %b | %b | %b", $time, a, b, y);

        a = 1; b = 0; #10;
        $display("%0t\t | %b | %b | %b", $time, a, b, y);

        a = 1; b = 1; #10;
        $display("%0t\t | %b | %b | %b", $time, a, b, y);

        $display("============================");
        $display("     仿真结束");
        $display("============================");
        $finish;
    end

endmodule