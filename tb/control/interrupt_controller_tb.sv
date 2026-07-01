`timescale 1ns/1ps

module interrupt_controller_tb;

logic clk;
logic rst_n;

logic event_detected;
logic interrupt_enable;

logic irq;

interrupt_controller dut
(
    .clk(clk),
    .rst_n(rst_n),
    .event_detected(event_detected),
    .interrupt_enable(interrupt_enable),
    .irq(irq)
);

always #5 clk = ~clk;

initial
begin

    clk = 0;

    rst_n = 0;
    event_detected = 0;
    interrupt_enable = 0;

    #15;

    rst_n = 1;

    interrupt_enable = 1;

    #10;

    event_detected = 1;

    #10;

    $display("------------------------");
    $display("IRQ = %0d",irq);
    $display("------------------------");

    event_detected = 0;

    #10;

    $display("------------------------");
    $display("IRQ = %0d",irq);
    $display("------------------------");

    interrupt_enable = 0;
    event_detected = 1;

    #10;

    $display("------------------------");
    $display("IRQ = %0d",irq);
    $display("------------------------");

    #20;

    $finish;

end

endmodule
