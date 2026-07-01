`timescale 1ns/1ps

module sensor_interface_tb;

logic clk;
logic rst_n;

logic sample_valid;
logic [11:0] sample_in;

logic fifo_wr_en;
logic [11:0] fifo_data;

sensor_interface dut
(
    .clk(clk),
    .rst_n(rst_n),

    .sample_valid(sample_valid),
    .sample_in(sample_in),

    .fifo_wr_en(fifo_wr_en),
    .fifo_data(fifo_data)
);

always #5 clk = ~clk;

initial
begin

    clk = 0;
    rst_n = 0;

    sample_valid = 0;
    sample_in = 0;

    #20;
    rst_n = 1;

    @(posedge clk);

    sample_valid = 1;
    sample_in = 12'h123;

    @(posedge clk);

    sample_in = 12'hABC;

    @(posedge clk);

    sample_valid = 0;

    #2;

    $display("--------------------------------");
    $display("WR_EN = %0d", fifo_wr_en);
    $display("FIFO_DATA = %03h", fifo_data);
    $display("--------------------------------");

    #20;

    $finish;

end

endmodule
