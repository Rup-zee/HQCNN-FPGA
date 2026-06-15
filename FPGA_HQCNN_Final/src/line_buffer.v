module line_buffer #(
    parameter WIDTH = 16
)(
    input clk,
    input rst,

    input [7:0] pixel_in,
    input pixel_valid,

    output reg window_valid,

    output reg [7:0] win00,
    output reg [7:0] win01,
    output reg [7:0] win02,

    output reg [7:0] win10,
    output reg [7:0] win11,
    output reg [7:0] win12,

    output reg [7:0] win20,
    output reg [7:0] win21,
    output reg [7:0] win22,

    output reg [3:0] write_ptr,
    output reg [31:0] pixel_count
);

reg [7:0] row0 [0:WIDTH-1];
reg [7:0] row1 [0:WIDTH-1];
reg [7:0] row2 [0:WIDTH-1];

integer i;

always @(posedge clk) begin

    if(rst) begin

        write_ptr <= 0;
        pixel_count <= 0;
        window_valid <= 0;

        win00 <= 0; win01 <= 0; win02 <= 0;
        win10 <= 0; win11 <= 0; win12 <= 0;
        win20 <= 0; win21 <= 0; win22 <= 0;

        for(i=0;i<WIDTH;i=i+1) begin
            row0[i] <= 0;
            row1[i] <= 0;
            row2[i] <= 0;
        end

    end

    else if(pixel_valid) begin

        // ---------------------------------
        // Store incoming pixel
        // ---------------------------------

        row0[write_ptr] <= pixel_in;

        pixel_count <= pixel_count + 1;

        // ---------------------------------
        // End of row reached
        // ---------------------------------

        if(write_ptr == WIDTH-1) begin

            write_ptr <= 0;

            for(i=0;i<WIDTH;i=i+1) begin
                row2[i] <= row1[i];
                row1[i] <= row0[i];
            end

        end

        else begin

            write_ptr <= write_ptr + 1;

        end

        // ---------------------------------
        // Window becomes valid after:
        // 2 rows + 3 cols
        // ---------------------------------

        if(pixel_count >= (2*WIDTH + 3))
            window_valid <= 1;

        // ---------------------------------
        // Generate 3×3 window
        // ---------------------------------

        if(write_ptr >= 2) begin

            win00 <= row2[write_ptr-2];
            win01 <= row2[write_ptr-1];
            win02 <= row2[write_ptr];

            win10 <= row1[write_ptr-2];
            win11 <= row1[write_ptr-1];
            win12 <= row1[write_ptr];

            win20 <= row0[write_ptr-2];
            win21 <= row0[write_ptr-1];
            win22 <= row0[write_ptr];

        end

    end

end

endmodule
