`timescale 1ns/1ps     // 时间单位：#1 代表 1 纳秒

module tb_mux2;        // testbench 没有引脚，所以没有括号

    reg  a, b, sel;    // 我们要拨的开关，用 reg（能被赋值、能保持住）
    wire y;            // 我们要看的灯，用 wire（由 mux2 驱动）

    // 把 mux2 插到实验台上：点后面是 mux2 的脚，括号里是实验台上的线
    mux2 dut (.a(a), .b(b), .sel(sel), .y(y));

    /*
    initial begin      // initial 里的代码从时间 0 开始，按顺序执行一次
        a = 0; b = 1; sel = 0;
        #10;           // 等 10 纳秒，让电路反应
        $display("sel=%b a=%b b=%b -> y=%b", sel, a, b, y);

        a = 0; b = 1; sel = 1;
        #10;
        $display("sel=%b a=%b b=%b -> y=%b", sel, a, b, y);

        a = 1; b = 0; sel = 0;   // 第 3 组：你自己挑一组值
        #10;
        $display("sel=%b a=%b b=%b -> y=%b", sel, a, b, y);

        $finish;       // 结束仿真
    end
    */

        integer i;         // 循环用的计数器
    integer errors;    // 错误计数

    initial begin
        $dumpfile("build/mux2.vcd");   // 波形文件存到这里
        $dumpvars(0, tb_mux2);         // 记录 tb_mux2 里所有信号

        errors = 0;
        for (i = 0; i < 8; i = i + 1) begin
            {sel, b, a} = i;   // 把 i 的 3 个比特分给 sel、b、a
            #10;
            if (y !== (sel ? b : a)) begin      // 期望值：按 mux 的规则算
                errors = errors + 1;
                $display("ERROR: sel=%b a=%b b=%b y=%b", sel, a, b, y);
            end
        end

        if (errors == 0) $display("PASS");
        else             $display("FAIL");
        $finish;
    end

endmodule
