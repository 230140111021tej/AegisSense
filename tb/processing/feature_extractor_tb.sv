`timescale 1ns/1ps

module feature_extractor_tb;

logic [11:0] w0;
logic [11:0] w1;
logic [11:0] w2;
logic [11:0] w3;
logic [11:0] w4;
logic [11:0] w5;
logic [11:0] w6;
logic [11:0] w7;

logic [11:0] peak;
logic [11:0] minimum;
logic [11:0] peak_to_peak;
logic [15:0] average;

feature_extractor dut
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
    .average(average)
);

initial
begin

    w0 = 10;
    w1 = 15;
    w2 = 22;
    w3 = 30;
    w4 = 18;
    w5 = 12;
    w6 = 8;
    w7 = 20;

    #5;

    $display("--------------------------------");
    $display("Peak         = %0d", peak);
    $display("Minimum      = %0d", minimum);
    $display("Peak-Peak    = %0d", peak_to_peak);
    $display("Average      = %0d", average);
    $display("--------------------------------");

    #10;

    $finish;

end

endmodule
