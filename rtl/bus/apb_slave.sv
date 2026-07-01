module apb_slave
(
    input logic PCLK,
    input logic PRESETn,

    input logic PSEL,
    input logic PENABLE,
    input logic PWRITE,

    input logic [7:0] PADDR,
    input logic [31:0] PWDATA,

    output logic [31:0] PRDATA,
    output logic PREADY,

    output logic wr_en,
    output logic rd_en,

    output logic [7:0] addr,
    output logic [31:0] wdata,

    input logic [31:0] rdata
);

always_comb
begin
    wr_en = 0;
    rd_en = 0;

    addr = PADDR;
    wdata = PWDATA;

    PRDATA = rdata;

    PREADY = 1'b1;

    if(PSEL && PENABLE)
    begin
        if(PWRITE)
            wr_en = 1'b1;
        else
            rd_en = 1'b1;
    end
end

endmodule
