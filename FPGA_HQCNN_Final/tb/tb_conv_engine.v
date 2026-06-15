`timescale 1ns/1ps

module tb_conv_engine;

reg signed [7:0] win00,win01,win02;
reg signed [7:0] win10,win11,win12;
reg signed [7:0] win20,win21,win22;

reg signed [7:0] w0,w1,w2,w3,w4,w5,w6,w7,w8;

wire signed [15:0] conv_raw;

conv_engine uut(

    .win00(win00),
    .win01(win01),
    .win02(win02),

    .win10(win10),
    .win11(win11),
    .win12(win12),

    .win20(win20),
    .win21(win21),
    .win22(win22),

    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7),
    .w8(w8),

    .conv_raw(conv_raw)

);

initial begin

    win00 = 8'd20;
    win01 = 8'd20;
    win02 = 8'd20;

    win10 = 8'd20;
    win11 = 8'd20;
    win12 = 8'd20;

    win20 = 8'd20;
    win21 = 8'd20;
    win22 = 8'd20;
    w0 = 5;
    w1 = 10;
    w2 = 2;
    w3 = 7;
    w4 = -100;
    w5 = 6;
    w6 = 2;
    w7 = 9;
    w8 = -7;

    #10;

    $display("conv_raw = %d",conv_raw);

    $finish;

end

endmodule
