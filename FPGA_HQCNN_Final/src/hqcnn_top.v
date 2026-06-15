module hqcnn_top(

    input clk,
    input rst,
    input start,

    input [7:0] pixel_in,
    input pixel_valid,

    output busy,
    output output_valid,

    output signed [15:0] conv_raw,
    output pred_class,

    output signed [31:0] dbg_score0,
    output signed [31:0] dbg_score1,
    // debug
    output signed [23:0] dbg_fc0,
    output signed [23:0] dbg_fc1,
    output signed [23:0] dbg_fc2,
    output signed [23:0] dbg_fc3,
    output [7:0] dbg_win11,
    output signed [7:0] dbg_q11,
    output signed [15:0] dbg_relu,
    output signed [15:0] dbg_pool,
    output [1:0] state,
    output pixel_accept,
    output compute_enable

);

//
// FSM
//

fsm_controller ctrl(

    .clk(clk),
    .rst(rst),
    .start(start),
    .window_valid(window_valid),

    .busy(busy),
    .output_valid(output_valid),

    .pixel_accept(pixel_accept),
    .compute_enable(compute_enable),

    .state(state)

);

wire gated_pixel_valid;

assign gated_pixel_valid =
    pixel_valid & pixel_accept;

//
// Window signals
//

wire window_valid;

wire [7:0] win00;
wire [7:0] win01;
wire [7:0] win02;

wire [7:0] win10;
wire [7:0] win11;
wire [7:0] win12;

wire [7:0] win20;
wire [7:0] win21;
wire [7:0] win22;

wire [3:0] write_ptr;
wire [31:0] pixel_count;

//
// Weights
//

wire signed [7:0] w0,w1,w2;
wire signed [7:0] w3,w4,w5;
wire signed [7:0] w6,w7,w8;

weight_provider weights(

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

//
// Line Buffer
//

line_buffer #(
    .WIDTH(16)
)
lb(

    .clk(clk),
    .rst(rst),

    .pixel_in(pixel_in),
    .pixel_valid(gated_pixel_valid),

    .window_valid(window_valid),

    .win00(win00),
    .win01(win01),
    .win02(win02),

    .win10(win10),
    .win11(win11),
    .win12(win12),

    .win20(win20),
    .win21(win21),
    .win22(win22),

    .write_ptr(write_ptr),
    .pixel_count(pixel_count)

);

//
// Quantum Feature Extraction
//

wire signed [7:0] q00,q01,q02;
wire signed [7:0] q10,q11,q12;
wire signed [7:0] q20,q21,q22;

quantum_fe qfe00(.win11(win00), .theta(), .sin_out(), .q_feature(q00));
quantum_fe qfe01(.win11(win01), .theta(), .sin_out(), .q_feature(q01));
quantum_fe qfe02(.win11(win02), .theta(), .sin_out(), .q_feature(q02));

quantum_fe qfe10(.win11(win10), .theta(), .sin_out(), .q_feature(q10));
quantum_fe qfe11(.win11(win11), .theta(), .sin_out(), .q_feature(q11));
quantum_fe qfe12(.win11(win12), .theta(), .sin_out(), .q_feature(q12));

quantum_fe qfe20(.win11(win20), .theta(), .sin_out(), .q_feature(q20));
quantum_fe qfe21(.win11(win21), .theta(), .sin_out(), .q_feature(q21));
quantum_fe qfe22(.win11(win22), .theta(), .sin_out(), .q_feature(q22));

//
// Convolution
//

wire signed [15:0] conv_raw_internal;

conv_engine conv(

    .q00(q00),
    .q01(q01),
    .q02(q02),

    .q10(q10),
    .q11(q11),
    .q12(q12),

    .q20(q20),
    .q21(q21),
    .q22(q22),

    .w0(w0),
    .w1(w1),
    .w2(w2),

    .w3(w3),
    .w4(w4),
    .w5(w5),

    .w6(w6),
    .w7(w7),
    .w8(w8),

    .conv_raw(conv_raw_internal)

);
assign conv_raw =
    (compute_enable) ? conv_raw_internal : 16'sd0;

//
// FC1 Weights
//

wire signed [7:0] fc_w0;
wire signed [7:0] fc_w1;
wire signed [7:0] fc_w2;
wire signed [7:0] fc_w3;

wire signed [7:0] fc_b0;
wire signed [7:0] fc_b1;
wire signed [7:0] fc_b2;
wire signed [7:0] fc_b3;
//
// FC2 Weights
//

wire signed [7:0] fc2_w00;
wire signed [7:0] fc2_w01;
wire signed [7:0] fc2_w02;
wire signed [7:0] fc2_w03;

wire signed [7:0] fc2_w10;
wire signed [7:0] fc2_w11;
wire signed [7:0] fc2_w12;
wire signed [7:0] fc2_w13;

wire signed [15:0] fc2_b0;
wire signed [15:0] fc2_b1;

//
// FC2 Outputs
//

wire signed [31:0] score0;
wire signed [31:0] score1;
//
// FC1 Outputs
//

wire signed [23:0] fc0;
wire signed [23:0] fc1;
wire signed [23:0] fc2;
wire signed [23:0] fc3;

//
// ReLU
//

wire signed [15:0] relu_out;

relu relu_inst(

    .conv_in(conv_raw),
    .relu_out(relu_out)

);

//
// MaxPool
//

wire signed [15:0] pool_out;
wire pool_valid;

maxpool_2x2 pool_inst(

    .clk(clk),
    .rst(rst),

    .relu_in(relu_out),
    .in_valid(output_valid),

    .pool_out(pool_out),
    .out_valid(pool_valid)

);
//
// FC1 Weight Memory
//

fc1_weight_provider fc_weights(

    .w0(fc_w0),
    .w1(fc_w1),
    .w2(fc_w2),
    .w3(fc_w3),

    .b0(fc_b0),
    .b1(fc_b1),
    .b2(fc_b2),
    .b3(fc_b3)

);
//
// FC2 Weight Memory
//

fc2_weight_provider fc2_weights(

    .w00(fc2_w00),
    .w01(fc2_w01),
    .w02(fc2_w02),
    .w03(fc2_w03),

    .w10(fc2_w10),
    .w11(fc2_w11),
    .w12(fc2_w12),
    .w13(fc2_w13),

    .b0(fc2_b0),
    .b1(fc2_b1)

);

//
// FC2 Layer
//

fc2_layer fc2_inst(

    .n0(fc0),
    .n1(fc1),
    .n2(fc2),
    .n3(fc3),

    .w00(fc2_w00),
    .w01(fc2_w01),
    .w02(fc2_w02),
    .w03(fc2_w03),

    .w10(fc2_w10),
    .w11(fc2_w11),
    .w12(fc2_w12),
    .w13(fc2_w13),

    .b0(fc2_b0),
    .b1(fc2_b1),

    .score0(score0),
    .score1(score1)

);

//
// Final Classifier
//

argmax argmax_inst(

    .score0(score0),
    .score1(score1),

    .pred_class(pred_class)

);

//
// FC1 Layer
//

fc1_layer fc1_inst(

    .x(pool_out),

    .w0(fc_w0),
    .w1(fc_w1),
    .w2(fc_w2),
    .w3(fc_w3),

    .b0(fc_b0),
    .b1(fc_b1),
    .b2(fc_b2),
    .b3(fc_b3),

    .n0(fc0),
    .n1(fc1),
    .n2(fc2),
    .n3(fc3)

);

//
// Debug Outputs
//

assign dbg_win11 = win11;
assign dbg_q11   = q11;
assign dbg_relu  = relu_out;
assign dbg_pool  = pool_out;

assign dbg_fc0 = fc0;
assign dbg_fc1 = fc1;
assign dbg_fc2 = fc2;
assign dbg_fc3 = fc3;
assign dbg_score0 = score0;
assign dbg_score1 = score1;
endmodule
