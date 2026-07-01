`timescale 1ns/1ps

module energy_calculator_tb;

logic [11:0] w0,w1,w2,w3,w4,w5,w6,w7;
logic [31:0] energy;

energy_calculator dut
(
    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7),
    .energy(energy)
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

    $display("------------------------------");
    $display("Energy = %0d", energy);
    $display("------------------------------");

    #10;
    $finish;

end

endmodule
