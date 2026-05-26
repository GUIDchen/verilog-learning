module mux_8to1 (
    input  [7:0] data,      // 8路输入
    input  [2:0] sel,       // 3位选择信号
    output       out
);

    assign out = data[sel];

endmodule