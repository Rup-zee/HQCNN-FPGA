module fc1_weight_provider(

    output signed [7:0] w0,
    output signed [7:0] w1,
    output signed [7:0] w2,
    output signed [7:0] w3,

    output signed [7:0] b0,
    output signed [7:0] b1,
    output signed [7:0] b2,
    output signed [7:0] b3

);

reg signed [7:0] mem [0:7];

initial
begin
    $readmemh(
        "./vlsi_weights/fc1_weights.hex",
        mem
    );
end

assign w0 = mem[0];
assign w1 = mem[1];
assign w2 = mem[2];
assign w3 = mem[3];

assign b0 = mem[4];
assign b1 = mem[5];
assign b2 = mem[6];
assign b3 = mem[7];

endmodule
