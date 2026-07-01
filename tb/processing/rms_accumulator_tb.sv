`timescale 1ns/1ps

module rms_accumulator_tb;

logic [11:0] w0,w1,w2,w3,w4,w5,w6,w7;

logic [31:0] mean_square;

rms_accumulator dut
(
    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7),

    .mean_square(mean_square)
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

    #5;

    $display("-------------------------------");
    $display("Mean Square = %0d",mean_square);
    $display("-------------------------------");

    #10;

    $finish;

end

endmodule
