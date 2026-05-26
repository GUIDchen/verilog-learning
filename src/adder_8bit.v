module adder_8bit (
    input  [7:0] a,
    input  [7:0] b,
    input        cin,       // 进位输入
    output [7:0] sum,
    output       cout       // 进位输出
);

    assign {cout, sum} = a + b + cin;

endmodule