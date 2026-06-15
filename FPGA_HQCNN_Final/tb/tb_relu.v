`timescale 1ns/1ps

module tb_relu;

reg signed [15:0] conv_in;
wire signed [15:0] relu_out;

relu dut(
    .conv_in(conv_in),
    .relu_out(relu_out)
);

initial begin

    $display("Testing ReLU");

    conv_in = 16'sd2000;
    #10;
    $display("IN=%0d OUT=%0d", conv_in, relu_out);

    conv_in = 16'sd500;
    #10;
    $display("IN=%0d OUT=%0d", conv_in, relu_out);

    conv_in = -16'sd500;
    #10;
    $display("IN=%0d OUT=%0d", conv_in, relu_out);

    conv_in = -16'sd2000;
    #10;
    $display("IN=%0d OUT=%0d", conv_in, relu_out);

    $finish;

end

endmodule
