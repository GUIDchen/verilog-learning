
`timescale 1ns / 1ps

module tb_mux_8to1;

    reg  [7:0] data;
    reg  [2:0] sel;
    wire       out;

    mux_8to1 uut (
        .data(data),
        .sel(sel),
        .out(out)
    );

    initial begin
        $dumpfile("waveform_mux.vcd");
        $dumpvars(0, tb_mux_8to1);
    end

    initial begin
        $display("================================");
        $display("      8选1 MUX仿真测试");
        $display("================================");
        $display("data\t\t | sel | out");
        $display("--------------------------------");

        data = 8'b1010_0101;  // 第0位=1, 第2位=1, 第4位=1, 第6位=1

        sel = 3'd0; #10;
        $display("%b | %d   | %b", data, sel, out);

        sel = 3'd1; #10;
        $display("%b | %d   | %b", data, sel, out);

        sel = 3'd2; #10;
        $display("%b | %d   | %b", data, sel, out);

        sel = 3'd3; #10;
        $display("%b | %d   | %b", data, sel, out);

        sel = 3'd7; #10;
        $display("%b | %d   | %b", data, sel, out);

        $display("================================");
        $display("      仿真结束");
        $display("================================");
        $finish;
    end

endmodule