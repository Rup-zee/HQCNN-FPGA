`timescale 1ns/1ps

module tb_fsm_controller;

reg clk;
reg rst;

reg start;
reg window_valid;

wire pixel_accept;
wire compute_enable;
wire output_valid;

wire busy;
wire done;

wire [2:0] state;

fsm_controller uut(

    .clk(clk),
    .rst(rst),

    .start(start),
    .window_valid(window_valid),

    .pixel_accept(pixel_accept),
    .compute_enable(compute_enable),
    .output_valid(output_valid),

    .busy(busy),
    .done(done),

    .state(state)

);

always #5 clk = ~clk;

initial begin

    $dumpfile("fsm_controller.vcd");
    $dumpvars(0,tb_fsm_controller);

    clk = 0;
    rst = 1;

    start = 0;
    window_valid = 0;

    // reset
    #20;
    rst = 0;

    // start accelerator
    #20;
    start = 1;

    #10;
    start = 0;

    // simulate line buffer becoming ready
    #50;
    window_valid = 1;

    #10;
    window_valid = 0;

    // allow FSM to finish
    #100;

    $finish;

end

endmodule
