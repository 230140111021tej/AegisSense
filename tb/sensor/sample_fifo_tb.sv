`timescale 1ns/1ps

module sample_fifo_tb;

logic clk;
logic rst_n;

logic wr_en;
logic rd_en;

logic [11:0] din;
logic [11:0] dout;

logic full;
logic empty;

logic [4:0] level;

sample_fifo dut
(
    .clk(clk),
    .rst_n(rst_n),

    .wr_en(wr_en),
    .rd_en(rd_en),

    .din(din),
    .dout(dout),

    .full(full),
    .empty(empty),
    .level(level)
);

always #5 clk=~clk;

integer i;

initial
begin

    clk=0;
    rst_n=0;

    wr_en=0;
    rd_en=0;
    din=0;

    #20;

    rst_n=1;

    //-----------------------------------
    // Fill FIFO
    //-----------------------------------

    for(i=0;i<16;i=i+1)
    begin

        @(posedge clk);

        wr_en=1;
        din=i;

    end

    @(posedge clk);

    wr_en=0;

    $display("--------------------------------");
    $display("FULL=%0d LEVEL=%0d",full,level);

    //-----------------------------------
    // Empty FIFO
    //-----------------------------------

    for(i=0;i<16;i=i+1)
    begin

        @(posedge clk);

        rd_en=1;

    end

    @(posedge clk);

    rd_en=0;

    $display("--------------------------------");
    $display("EMPTY=%0d LEVEL=%0d",empty,level);

    $finish;

end

endmodule
