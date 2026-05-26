`timescale 1ns / 1ps

module tb_shift_reg;

    reg        clk, rst_n, load, dir, s_in;
    reg  [7:0] data_in;
    wire [7:0] data_out;

    shift_reg uut (
        .clk(clk),
        .rst_n(rst_n),
        .load(load),
        .dir(dir),
        .data_in(data_in),
        .s_in(s_in),
        .data_out(data_out)
    );

    initial clk = 0;
    always #10 clk = ~clk;

    initial begin
        $dumpfile("waveform_shift.vcd");
        $dumpvars(0, tb_shift_reg);
    end

    initial begin
        $display("================================");
        $display("      移位寄存器仿真测试");
        $display("================================");
        $display("Time\t | load | dir | s_in | data_out");
        $display("--------------------------------");

        rst_n = 0; load = 0; dir = 0; s_in = 0; data_in = 8'h00;
        #25;

        rst_n = 1; load = 1; data_in = 8'b1010_0101; #20;
        $display("%0t\t | %b    | %b   | %b    | %b", $time, load, dir, s_in, data_out);

        load = 0; dir = 1; s_in = 1; #20;  // 左移，串入1
        $display("%0t\t | %b    | %b   | %b    | %b", $time, load, dir, s_in, data_out);

        s_in = 0; #20;  // 左移，串入0
        $display("%0t\t | %b    | %b   | %b    | %b", $time, load, dir, s_in, data_out);

        dir = 0; s_in = 1; #20;  // 右移，串入1
        $display("%0t\t | %b    | %b   | %b    | %b", $time, load, dir, s_in, data_out);

        load = 1; data_in = 8'hFF; #20;  // 重新加载
        $display("%0t\t | %b    | %b   | %b    | %b", $time, load, dir, s_in, data_out);

        $display("================================");
        $display("      仿真结束");
        $display("================================");
        $finish;
    end

endmodule