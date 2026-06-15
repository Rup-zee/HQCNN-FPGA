module fc2_layer(

    input signed [23:0] n0,
    input signed [23:0] n1,
    input signed [23:0] n2,
    input signed [23:0] n3,

    input signed [7:0] w00,
    input signed [7:0] w01,
    input signed [7:0] w02,
    input signed [7:0] w03,

    input signed [7:0] w10,
    input signed [7:0] w11,
    input signed [7:0] w12,
    input signed [7:0] w13,

    input signed [15:0] b0,
    input signed [15:0] b1,

    output signed [31:0] score0,
    output signed [31:0] score1

);

assign score0 =
n0*w00 +
n1*w01 +
n2*w02 +
n3*w03 +
b0;

assign score1 =
n0*w10 +
n1*w11 +
n2*w12 +
n3*w13 +
b1;

endmodule
