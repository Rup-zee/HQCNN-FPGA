module relu(

    input  signed [15:0] conv_in,
    output signed [15:0] relu_out

);

assign relu_out = (conv_in < 0) ? 16'd0 : conv_in;

endmodule
