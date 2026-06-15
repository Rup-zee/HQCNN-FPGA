module maxpool_2x2(

    input clk,
    input rst,

    input in_valid,
    input signed [15:0] relu_in,

    output reg out_valid,
    output reg signed [15:0] pool_out

);

reg signed [15:0] p0,p1,p2,p3;
reg [1:0] count;

reg signed [15:0] max01;
reg signed [15:0] max23;

always @(posedge clk or posedge rst)
begin

    if(rst)
    begin
	p0 <= 0;
	p1 <= 0;
	p2 <= 0;	
	p3 <= 0;
        count <= 0;
        out_valid <= 0;
        pool_out <= 0;
    end

    else
    begin

        out_valid <= 0;

        if(in_valid)
        begin

            case(count)

                2'd0: p0 <= relu_in;
                2'd1: p1 <= relu_in;
                2'd2: p2 <= relu_in;

                2'd3:
		begin

			max01 = (p0 > p1) ? p0 : p1;

			// compare p2 against CURRENT input
			max23 = (p2 > relu_in) ? p2 : relu_in;

			pool_out <= (max01 > max23) ? max01 : max23;

			p3 <= relu_in;

			out_valid <= 1;


                end

            endcase

            count <= count + 1;

        end

    end

end

endmodule
