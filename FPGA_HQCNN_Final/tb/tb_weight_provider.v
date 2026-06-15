`timescale 1ns/1ps

module tb_weight_provider;

wire signed [7:0] w0;
wire signed [7:0] w1;
wire signed [7:0] w2;
wire signed [7:0] w3;
wire signed [7:0] w4;
wire signed [7:0] w5;
wire signed [7:0] w6;
wire signed [7:0] w7;
wire signed [7:0] w8;

weight_provider uut(

    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7),
    .w8(w8)

);

initial begin

    $display("Weights:");

    #10;

    $display("%d %d %d %d %d %d %d %d %d",
        w0,w1,w2,w3,w4,w5,w6,w7,w8);

    $finish;

end

endmodule
