`timescale 1ns/1ps

module tb_hqcnn_top;

reg clk;
reg rst;
reg start;

reg [7:0] pixel_in;
reg pixel_valid;

wire busy;
wire output_valid;
wire pred_class;
wire signed [31:0] dbg_score0;
wire signed [31:0] dbg_score1;
wire signed [15:0] conv_raw;
wire signed [23:0] dbg_fc0;
wire signed [23:0] dbg_fc1;
wire signed [23:0] dbg_fc2;
wire signed [23:0] dbg_fc3;
wire [7:0] dbg_win11;
wire signed [7:0] dbg_q11;
wire signed [15:0] dbg_relu;
wire signed [15:0] dbg_pool;

wire [1:0] state;
wire pixel_accept;
wire compute_enable;

hqcnn_top uut(

    .clk(clk),
    .rst(rst),
    .start(start),

    .pixel_in(pixel_in),
    .pixel_valid(pixel_valid),

    .busy(busy),
    .output_valid(output_valid),

    .conv_raw(conv_raw),
    .dbg_fc0(dbg_fc0),
    .dbg_fc1(dbg_fc1),
    .dbg_fc2(dbg_fc2),
    .dbg_fc3(dbg_fc3),

    .dbg_win11(dbg_win11),
    .dbg_q11(dbg_q11),
    .dbg_relu(dbg_relu),
    .dbg_pool(dbg_pool),
    .pred_class(pred_class),
    .dbg_score0(dbg_score0),
    .dbg_score1(dbg_score1),

    .state(state),
    .pixel_accept(pixel_accept),
    .compute_enable(compute_enable)

);

//
// Clock
//

always #5 clk = ~clk;

integer i;

initial begin

    clk = 0;
    rst = 1;
    start = 0;

    pixel_in = 0;
    pixel_valid = 0;

    $dumpfile("hqcnn_top.vcd");
    $dumpvars(0, tb_hqcnn_top);

    #20;
    rst = 0;

    #20;
    start = 1;

    #10;
    start = 0;

    pixel_valid = 1;

    //
    // stream 256 pixels
    //

    for(i=0;i<256;i=i+1)
    begin
        @(posedge clk);
        pixel_in <= i[7:0];
    end

    #500;
    $finish;

end

//
// Console monitor
//

initial begin
$monitor(
"T=%0t state=%b pool=%0d fc0=%0d fc1=%0d fc2=%0d fc3=%0d score0=%0d score1=%0d pred=%0d",
$time,
state,
dbg_pool,
dbg_fc0,
dbg_fc1,
dbg_fc2,
dbg_fc3,
dbg_score0,
dbg_score1,
pred_class
);
end

endmodule
