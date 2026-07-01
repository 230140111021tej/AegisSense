`timescale 1ns/1ps

module apb_slave_tb;

logic PCLK;
logic PRESETn;

logic PSEL;
logic PENABLE;
logic PWRITE;

logic [7:0]  PADDR;
logic [31:0] PWDATA;

logic [31:0] PRDATA;

logic PREADY;


logic wr_en;
logic rd_en;

logic [7:0]  addr;
logic [31:0] wdata;

logic [31:0] rdata;

apb_slave dut
(
    .PCLK(PCLK),
    .PRESETn(PRESETn),

    .PSEL(PSEL),
    .PENABLE(PENABLE),
    .PWRITE(PWRITE),

    .PADDR(PADDR),
    .PWDATA(PWDATA),

    .PRDATA(PRDATA),
    .PREADY(PREADY),
 

    .wr_en(wr_en),
    .rd_en(rd_en),

    .addr(addr),
    .wdata(wdata),

    .rdata(rdata)
);

always #5 PCLK = ~PCLK;

initial
begin

    PCLK = 0;
    PRESETn = 0;

    PSEL = 0;
    PENABLE = 0;
    PWRITE = 0;

    PADDR = 0;
    PWDATA = 0;
    rdata = 32'hCAFEBABE;

    #20;

    PRESETn = 1;

    //-----------------------------
    // Write Transaction
    //-----------------------------

    @(posedge PCLK);

    PSEL = 1;
    PENABLE = 1;
    PWRITE = 1;

    PADDR = 8'h10;
    PWDATA = 32'h12345678;

    #1;

    $display("WRITE");
    $display("wr_en=%0d rd_en=%0d", wr_en, rd_en);
    $display("addr=%h data=%h", addr, wdata);

    //-----------------------------
    // Read Transaction
    //-----------------------------

    @(posedge PCLK);

    PWRITE = 0;
    PADDR = 8'h20;

    #1;

    $display("READ");
    $display("wr_en=%0d rd_en=%0d", wr_en, rd_en);
    $display("addr=%h rdata=%h", addr, PRDATA);

    #20;

    $finish;

end

endmodule
