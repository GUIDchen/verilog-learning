`timescale 1ns / 1ps

module tb_traffic_light;

    reg        clk, rst_n;
    wire [2:0] light;

    traffic_light uut (
        .clk(clk),
        .rst_n(rst_n),
        .light(light)
    );

    initial clk = 0;
    always #10 clk = ~clk;  // 20ns周期

    initial begin
        $dumpfile("waveform_traffic.vcd");
        $dumpvars(0, tb_traffic_light);
    end

    initial begin
        $display("================================");
        $display("      交通灯仿真测试");
        $display("================================");
        $display("Time\t | light (RGB)");
        $display("--------------------------------");

        rst_n = 0;
        #25;
        rst_n = 1;

        // 观察两个完整周期
        repeat (100) begin
            #20;
            $display("%0t\t | %b", $time, light);
        end

        $display("================================");
        $display("      仿真结束");
        $display("================================");
        $finish;
    end

endmodule