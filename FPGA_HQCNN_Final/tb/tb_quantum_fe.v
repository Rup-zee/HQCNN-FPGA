`timescale 1ns/1ps

module tb_quantum_fe;

reg [7:0] win11;

wire [7:0] theta;
wire signed [7:0] sin_out;
wire signed [7:0] q_feature;

quantum_fe uut(

    .win11(win11),

    .theta(theta),
    .sin_out(sin_out),
    .q_feature(q_feature)

);

integer i;

initial begin

    $dumpfile("quantum_fe.vcd");
    $dumpvars(0,tb_quantum_fe);

    win11 = 0;

    for(i=0;i<256;i=i+1) begin

        win11 = i[7:0];

        #10;

        if ((i == 64) || (i == 128) || (i == 192))
            $display("theta=%0d sin_out=%0d", theta, sin_out);

    end

    $finish;

end

endmodule
