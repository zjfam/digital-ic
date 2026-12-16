`default_nettype none

module mux2(
    input a,
    input b,
    input sel,
    output y
    ); 

assign y = sel ? b : a;

endmodule

//sel = 0: 选 a, y 显示 a 的内容
//sel = 1: 选 b, y 显示 b 的内容
