`timescale 1ns/1ps

module variance_calculator_tb;

logic [15:0] average;

logic [11:0] w0,w1,w2,w3,w4,w5,w6,w7;

logic [31:0] variance;

variance_calculator dut
(
    .average(average),

    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7),

    .variance(variance)
);

initial
begin

    average = 16;

    w0=10;
    w1=15;
    w2=22;
    w3=30;
    w4=18;
    w5=12;
    w6=8;
    w7=20;

    #5;

    $display("----------------------");
    $display("Variance = %0d",variance);
    $display("----------------------");

    #10;

    $finish;

end

endmodule
