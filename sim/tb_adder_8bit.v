`timescale 1ns / 1ps

module tb_adder_8bit;

    reg  [7:0] a, b;
    reg        cin;
    wire [7:0] sum;
    wire       cout;

    adder_8bit uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        $dumpfile("waveform_adder.vcd");
        $dumpvars(0, tb_adder_8bit);
    end

    initial begin
        $display("================================");
        $display("      8位加法器仿真测试");
        $display("================================");
        $display("a\t + b\t + cin | sum\t | cout");
        $display("--------------------------------");

        a = 8'd10;  b = 8'd20;  cin = 0; #10;
        $display("%d\t + %d\t + %b   | %d\t | %b", a, b, cin, sum, cout);

        a = 8'd100; b = 8'd200; cin = 0; #10;
        $display("%d\t + %d\t + %b   | %d\t | %b", a, b, cin, sum, cout);

        a = 8'd255; b = 8'd1;   cin = 0; #10;
        $display("%d\t + %d\t + %b   | %d\t | %b", a, b, cin, sum, cout);

        a = 8'd255; b = 8'd255; cin = 1; #10;
        $display("%d\t + %d\t + %b   | %d\t | %b", a, b, cin, sum, cout);

        $display("================================");
        $display("      仿真结束");
        $display("================================");
        $finish;
    end

endmodule