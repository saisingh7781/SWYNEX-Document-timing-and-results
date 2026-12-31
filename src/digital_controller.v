`timescale 1ns/1ps

module digital_controller (
    input wire reset,
    input wire enable,
    input wire input_a,
    input wire input_b,
    output wire output_y
);

    // Active-high reset and enable-controlled AND logic
    assign output_y = reset ? 1'b0 :
                      enable ? (input_a & input_b) :
                      1'b0;

endmodule