module interrupt_controller
(
    input  logic clk,
    input  logic rst_n,

    input  logic event_detected,
    input  logic interrupt_enable,

    output logic irq
);

always_ff @(posedge clk or negedge rst_n)
begin

    if(!rst_n)
        irq <= 1'b0;

    else if(interrupt_enable && event_detected)
        irq <= 1'b1;

    else
        irq <= 1'b0;

end

endmodule
