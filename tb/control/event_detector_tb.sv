`timescale 1ns/1ps

module event_detector_tb;

logic event_detected;
logic [31:0] energy;
logic [31:0] variance;

logic [2:0] event_type;

event_detector dut
(
    .event_detected(event_detected),
    .energy(energy),
    .variance(variance),
    .event_type(event_type)
);

initial
begin

    event_detected = 1;
    energy = 2641;
    variance = 46;

    #10;

    $display("----------------");
    $display("EVENT TYPE = %0d",event_type);
    $display("----------------");

    energy = 5000;

    #10;

    $display("----------------");
    $display("EVENT TYPE = %0d",event_type);
    $display("----------------");

    variance = 200;
    energy = 100;

    #10;

    $display("----------------");
    $display("EVENT TYPE = %0d",event_type);
    $display("----------------");

    event_detected = 0;

    #10;

    $display("----------------");
    $display("EVENT TYPE = %0d",event_type);
    $display("----------------");

    #10;

    $finish;

end

endmodule
