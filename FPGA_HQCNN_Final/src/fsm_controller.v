module fsm_controller(

    input clk,
    input rst,

    input start,
    input window_valid,

    output reg pixel_accept,
    output reg compute_enable,
    output reg output_valid,

    output reg busy,

    output reg [1:0] state

);

localparam IDLE = 2'd0;
localparam LOAD = 2'd1;
localparam RUN  = 2'd2;

reg [1:0] next_state;

//
// State Register
//

always @(posedge clk or posedge rst)
begin

    if(rst)
        state <= IDLE;
    else
        state <= next_state;

end

//
// Next-State Logic
//

always @(*)
begin

    next_state = state;

    case(state)

        IDLE:
        begin
            if(start)
                next_state = LOAD;
        end

        LOAD:
        begin
            if(window_valid)
                next_state = RUN;
        end

        RUN:
        begin
            next_state = RUN;
        end

        default:
            next_state = IDLE;

    endcase

end

//
// Output Logic
//

always @(*)
begin

    pixel_accept   = 0;
    compute_enable = 0;
    output_valid   = 0;
    busy           = 0;

    case(state)

        IDLE:
        begin
            busy = 0;
        end

        LOAD:
        begin
            pixel_accept = 1;
            busy = 1;
        end

        RUN:
        begin
            pixel_accept   = 1;
            compute_enable = 1;
            output_valid   = window_valid;
            busy           = 1;
        end

    endcase

end

endmodule
