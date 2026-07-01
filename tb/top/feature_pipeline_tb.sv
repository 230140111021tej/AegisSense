`timescale 1ns/1ps

module feature_pipeline_tb;

logic clk;
logic rst_n;

logic [11:0] sample;

logic [11:0] peak;
logic [11:0] minimum;
logic [11:0] peak_to_peak;

logic [15:0] average;

logic [31:0] energy;
logic [31:0] variance;
logic [31:0] mean_square;

logic [3:0] zero_crossings;

feature_pipeline dut
(
    .clk(clk),
    .rst_n(rst_n),

    .sample(sample),

    .peak(peak),
    .minimum(minimum),
    .peak_to_peak(peak_to_peak),

    .average(average),

    .energy(energy),
    .variance(variance),
    .mean_square(mean_square),

    .zero_crossings(zero_crossings)
);

always #5 clk = ~clk;

initial
begin

    clk = 0;
    rst_n = 0;

    sample = 12'd30;

    #20;

    rst_n = 1;

    #20;

    $display("------------------------------");
    $display("Peak      = %0d",peak);
    $display("Average   = %0d",average);
    $display("Energy    = %0d",energy);
    $display("Variance  = %0d",variance);
    $display("------------------------------");

    #20;

    $finish;

end

endmodule
