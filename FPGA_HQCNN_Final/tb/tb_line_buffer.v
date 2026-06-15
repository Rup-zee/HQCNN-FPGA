`timescale 1ns/1ps

module tb_line_buffer;

reg clk;
reg rst;

reg [7:0] pixel_in;
reg pixel_valid;

wire window_valid;

wire [7:0] win00;
wire [7:0] win01;
wire [7:0] win02;

wire [7:0] win10;
wire [7:0] win11;
wire [7:0] win12;

wire [7:0] win20;
wire [7:0] win21;
wire [7:0] win22;

wire [3:0] write_ptr;
wire [31:0] pixel_count;

line_buffer #(
    .WIDTH(16)
) uut (

    .clk(clk),
    .rst(rst),

    .pixel_in(pixel_in),
    .pixel_valid(pixel_valid),

    .window_valid(window_valid),

    .win00(win00),
    .win01(win01),
    .win02(win02),

    .win10(win10),
    .win11(win11),
    .win12(win12),

    .win20(win20),
    .win21(win21),
    .win22(win22),

    .write_ptr(write_ptr),
    .pixel_count(pixel_count)
);

always #5 clk = ~clk;

integer i;

initial begin

    $dumpfile("line_buffer.vcd");
    $dumpvars(0,tb_line_buffer);

    clk = 0;
    rst = 1;

    pixel_valid = 0;
    pixel_in = 0;

    #20;

    rst = 0;

    #20;

    pixel_valid = 1;

    // Feed 64 pixels

    for(i=0;i<64;i=i+1) begin

        pixel_in = i;

        #10;

    end

    pixel_valid = 0;

    #100;

    $finish;

end

endmodule
