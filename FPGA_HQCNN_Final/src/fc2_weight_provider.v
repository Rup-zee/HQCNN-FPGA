module fc2_weight_provider(

    output signed [7:0] w00,
    output signed [7:0] w01,
    output signed [7:0] w02,
    output signed [7:0] w03,

    output signed [7:0] w10,
    output signed [7:0] w11,
    output signed [7:0] w12,
    output signed [7:0] w13,

    output signed [15:0] b0,
    output signed [15:0] b1

);

assign w00 = 8'sd2;
assign w01 = 8'sd1;
assign w02 = -8'sd1;
assign w03 = -8'sd2;

assign w10 = -8'sd2;
assign w11 = -8'sd1;
assign w12 = 8'sd1;
assign w13 = 8'sd2;

assign b0 = 0;
assign b1 = 0;

endmodule
