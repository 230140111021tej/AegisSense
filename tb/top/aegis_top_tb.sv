`timescale 1ns/1ps

module aegis_top_tb;

logic clk;
logic rst_n;

logic sample_valid;
logic [11:0] sample_in;

logic irq;

aegis_top dut
(
    .clk(clk),
    .rst_n(rst_n),

    .sample_valid(sample_valid),
    .sample_in(sample_in),

    .irq(irq)
);

always #5 clk = ~clk;

integer i;

initial
begin

    clk = 0;
    rst_n = 0;

    sample_valid = 0;
    sample_in  = 0;

    #20;

    rst_n = 1;

    //-----------------------------
    // Feed 32 samples
    //-----------------------------
    for(i=0;i<32;i=i+1)
    begin
        @(posedge clk);

        sample_valid = 1;
        sample_in  = i*4;
    end

    @(posedge clk);

    sample_valid = 0;

    repeat(20)
        @(posedge clk);

    $display("--------------------------------");
    $display("TOP LEVEL SIMULATION COMPLETE");
    $display("IRQ = %0d",irq);
    $display("--------------------------------");

    $finish;

end

endmodule
