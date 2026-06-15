module argmax(

    input signed [31:0] score0,
    input signed [31:0] score1,

    output pred_class

);

assign pred_class =
(score1 > score0);

endmodule
