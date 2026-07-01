`timescale 1ns/1ps

module feature_engine_tb;

logic [11:0] w0,w1,w2,w3,w4,w5,w6,w7;

logic [11:0] peak;
logic [11:0] minimum;
logic [11:0] peak_to_peak;

logic [15:0] average;

logic [31:0] energy;
logic [31:0] variance;
logic [31:0] mean_square;

logic [3:0] zero_crossings;

feature_engine dut
(
    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7),

    .peak(peak),
    .minimum(minimum),
    .peak_to_peak(peak_to_peak),

    .average(average),

    .energy(energy),
    .variance(variance),
    .mean_square(mean_square),

    .zero_crossings(zero_crossings)
);

initial
begin

    w0=10;
    w1=15;
    w2=22;
    w3=30;
    w4=18;
    w5=12;
    w6=8;
    w7=20;

    #10;

    $display("-------------------------------");
    $display("Peak           = %0d",peak);
    $display("Minimum        = %0d",minimum);
    $display("Peak-Peak      = %0d",peak_to_peak);
    $display("Average        = %0d",average);
    $display("Energy         = %0d",energy);
    $display("Variance       = %0d",variance);
    $display("Mean Square    = %0d",mean_square);
    $display("Zero Crossing  = %0d",zero_crossings);
    $display("-------------------------------");

    #10;

    $finish;

end

endmodule
