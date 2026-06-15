module fc_layer1(

    input signed [15:0] x,

    output signed [15:0] n0,
    output signed [15:0] n1,
    output signed [15:0] n2,
    output signed [15:0] n3

);

assign n0 = (x <<< 1);
assign n1 = x;
assign n2 = -x;
assign n3 = -(x <<< 1);

endmodule
