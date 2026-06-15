module sine_lut(

    input [7:0] theta,

    output reg signed [7:0] sin_out

);

reg [7:0] lut [0:255];

initial begin

    $readmemh("./src/sine_lut.hex", lut);

end

always @(*) begin

    sin_out = lut[theta];

end

endmodule
