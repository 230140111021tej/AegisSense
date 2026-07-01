`timescale 1ns/1ps

module apb_subsystem_tb;

logic PCLK;
logic PRESETn;

logic PSEL;
logic PENABLE;
logic PWRITE;

logic [7:0]  PADDR;
logic [31:0] PWDATA;

logic [31:0] PRDATA;
logic PREADY;

apb_subsystem dut
(
    .PCLK(PCLK),
    .PRESETn(PRESETn),

    .PSEL(PSEL),
    .PENABLE(PENABLE),
    .PWRITE(PWRITE),

    .PADDR(PADDR),
    .PWDATA(PWDATA),

    .PRDATA(PRDATA),
    .PREADY(PREADY)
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

    #20;

    PRESETn = 1;

    //-----------------------------
    // WRITE
    //-----------------------------

    @(posedge PCLK);

    PSEL     = 1;
    PENABLE  = 1;
    PWRITE   = 1;

  PADDR = 8'h10;
    PWDATA   = 32'hDEADBEEF;

    @(posedge PCLK);

    //-----------------------------
    // READ
    //-----------------------------

    PWRITE = 0;
  PADDR = 8'h10;

    @(posedge PCLK);

    #1;

    $display("--------------------------------");
    $display("APB READ DATA = %h", PRDATA);
    $display("--------------------------------");

    #20;

    $finish;

end

endmodule
