`timescale 1ns/1ps

module zero_crossing_detector_tb;

logic [11:0] w0;
logic [11:0] w1;
logic [11:0] w2;
logic [11:0] w3;
logic [11:0] w4;
logic [11:0] w5;
logic [11:0] w6;
logic [11:0] w7;

logic [3:0] zero_crossings;

zero_crossing_detector dut
(
    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7),
    .zero_crossings(zero_crossings)
);

initial
begin

    // Below, Above, Below, Above...
    w0 = 1000;
    w1 = 3000;
    w2 = 1000;
    w3 = 3000;
    w4 = 1000;
    w5 = 3000;
    w6 = 1000;
    w7 = 3000;

    #5;

    $display("--------------------------------");
    $display("Zero Crossings = %0d", zero_crossings);
    $display("--------------------------------");

    #10;

    $finish;

end

endmodule
