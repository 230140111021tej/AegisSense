`timescale 1ns/1ps

module register_bank_tb;

logic clk;
logic rst_n;

logic wr_en;
logic rd_en;

logic [7:0] addr;
logic [31:0] wdata;
logic [31:0] rdata;

register_bank dut
(
    .clk(clk),
    .rst_n(rst_n),

    .wr_en(wr_en),
    .rd_en(rd_en),

    .addr(addr),
    .wdata(wdata),

    .rdata(rdata)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    rst_n = 0;

    wr_en = 0;
    rd_en = 0;
    addr  = 0;
    wdata = 0;

    #20;
    rst_n = 1;

    //-------------------------
    // Write register 2
    //-------------------------

    @(posedge clk);
    wr_en = 1;
    addr  = 8'h08;
    wdata = 32'hDEADBEEF;

    @(posedge clk);
    wr_en = 0;

    //-------------------------
    // Read register 2
    //-------------------------

    @(posedge clk);
    rd_en = 1;
    addr  = 8'h08;

    #2;

    $display("--------------------------");
    $display("Register Read = %h", rdata);
    $display("--------------------------");

    @(posedge clk);
    rd_en = 0;

    #20;
    $finish;

end

endmodule
