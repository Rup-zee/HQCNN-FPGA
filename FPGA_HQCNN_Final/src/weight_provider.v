module weight_provider(

    output reg signed [7:0] w0,
    output reg signed [7:0] w1,
    output reg signed [7:0] w2,
    output reg signed [7:0] w3,
    output reg signed [7:0] w4,
    output reg signed [7:0] w5,
    output reg signed [7:0] w6,
    output reg signed [7:0] w7,
    output reg signed [7:0] w8
);

reg signed [7:0] weights [0:8];

initial begin

    $readmemh("./vlsi_weights/net_0_weight.hex", weights);

    w0 = weights[0];
    w1 = weights[1];
    w2 = weights[2];
    w3 = weights[3];
    w4 = weights[4];
    w5 = weights[5];
    w6 = weights[6];
    w7 = weights[7];
    w8 = weights[8];

end

endmodule
