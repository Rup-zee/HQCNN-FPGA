module conv_engine(

    input signed [7:0] q00,
    input signed [7:0] q01,
    input signed [7:0] q02,

    input signed [7:0] q10,
    input signed [7:0] q11,
    input signed [7:0] q12,

    input signed [7:0] q20,
    input signed [7:0] q21,
    input signed [7:0] q22,

    input signed [7:0] w0,
    input signed [7:0] w1,
    input signed [7:0] w2,
    input signed [7:0] w3,
    input signed [7:0] w4,
    input signed [7:0] w5,
    input signed [7:0] w6,
    input signed [7:0] w7,
    input signed [7:0] w8,

    output signed [15:0] conv_raw

);
wire signed [15:0] p0 = q00 * w0;
wire signed [15:0] p1 = q01 * w1;
wire signed [15:0] p2 = q02 * w2;

wire signed [15:0] p3 = q10 * w3;
wire signed [15:0] p4 = q11 * w4;
wire signed [15:0] p5 = q12 * w5;

wire signed [15:0] p6 = q20 * w6;
wire signed [15:0] p7 = q21 * w7;
wire signed [15:0] p8 = q22 * w8;
wire signed [16:0] s0 = p0 + p1;
wire signed [16:0] s1 = p2 + p3;
wire signed [16:0] s2 = p4 + p5;
wire signed [16:0] s3 = p6 + p7;

wire signed [17:0] t0 = s0 + s1;
wire signed [17:0] t1 = s2 + s3;

wire signed [18:0] u0 = t0 + t1;
assign conv_raw = u0 + p8;

endmodule
