module quantum_fe(

    input [7:0] win11,

    output [7:0] theta,

    output signed [7:0] sin_out,

    output signed [7:0] q_feature

);

assign theta = win11;

sine_lut lut_inst(

    .theta(theta),
    .sin_out(sin_out)

);

assign q_feature = sin_out;

endmodule
