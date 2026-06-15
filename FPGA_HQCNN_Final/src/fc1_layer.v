module fc1_layer(

    input signed [15:0] x,

    input signed [7:0] w0,
    input signed [7:0] w1,
    input signed [7:0] w2,
    input signed [7:0] w3,

    input signed [7:0] b0,
    input signed [7:0] b1,
    input signed [7:0] b2,
    input signed [7:0] b3,

    output signed [23:0] n0,
    output signed [23:0] n1,
    output signed [23:0] n2,
    output signed [23:0] n3

);

assign n0 = x*w0 + b0;
assign n1 = x*w1 + b1;
assign n2 = x*w2 + b2;
assign n3 = x*w3 + b3;

endmodule
