`timescale 1ns/1ps

module adaptive_threshold_engine_tb;

logic [31:0] energy;
logic [31:0] variance;

logic [11:0] peak;

logic [31:0] energy_threshold;
logic [31:0] variance_threshold;
logic [11:0] peak_threshold;

logic event_detected;

adaptive_threshold_engine dut
(
    .energy(energy),
    .variance(variance),
    .peak(peak),

    .energy_threshold(energy_threshold),
    .variance_threshold(variance_threshold),
    .peak_threshold(peak_threshold),

    .event_detected(event_detected)
);

initial
begin

    energy = 2641;
    variance = 46;
    peak = 30;

    energy_threshold = 2000;
    variance_threshold = 50;
    peak_threshold = 40;

    #10;

    $display("-------------------------");
    $display("EVENT = %0d",event_detected);
    $display("-------------------------");

    energy_threshold = 3000;

    #10;

    $display("-------------------------");
    $display("EVENT = %0d",event_detected);
    $display("-------------------------");

    #10;

    $finish;

end

endmodule
