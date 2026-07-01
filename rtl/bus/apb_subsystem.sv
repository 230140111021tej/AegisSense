module apb_subsystem
(
    input  logic        PCLK,
    input  logic        PRESETn,

    input  logic        PSEL,
    input  logic        PENABLE,
    input  logic        PWRITE,

    input  logic [7:0]  PADDR,
    input  logic [31:0] PWDATA,

    output logic [31:0] PRDATA,
    output logic        PREADY,

    // Threshold outputs
    output logic [31:0] energy_threshold,
    output logic [31:0] variance_threshold,
    output logic [11:0] peak_threshold
);

//////////////////////////////////////////////////////////
// Internal Signals
//////////////////////////////////////////////////////////

logic wr_en;
logic rd_en;

logic wr_en_reg;
logic rd_en_reg;

logic [7:0]  addr;
logic [31:0] wdata;
logic [31:0] rdata;

logic sel_control;
logic sel_status;
logic sel_config;
logic sel_data;

logic sel_threshold;
logic sel_window;

logic sel_int_enable;
logic sel_int_status;

//////////////////////////////////////////////////////////
// Address Decoder
//////////////////////////////////////////////////////////

address_decoder decoder
(
    .addr(addr),

    .sel_control(sel_control),
    .sel_status(sel_status),
    .sel_config(sel_config),
    .sel_data(sel_data),

    .sel_threshold(sel_threshold),
    .sel_window(sel_window),

    .sel_int_enable(sel_int_enable),
    .sel_int_status(sel_int_status)
);

//////////////////////////////////////////////////////////
// Register Enable Gating
//////////////////////////////////////////////////////////

assign wr_en_reg = wr_en & sel_threshold;
assign rd_en_reg = rd_en & sel_threshold;

//////////////////////////////////////////////////////////
// APB Slave
//////////////////////////////////////////////////////////

apb_slave apb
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

    // IMPORTANT: Connect outputs directly
    .wr_en(wr_en),
    .rd_en(rd_en),

    .addr(addr),
    .wdata(wdata),
    .rdata(rdata)
);

//////////////////////////////////////////////////////////
// Register Bank
//////////////////////////////////////////////////////////

register_bank regs
(
    .clk(PCLK),
    .rst_n(PRESETn),

    .wr_en(wr_en_reg),
    .rd_en(rd_en_reg),

    .addr(addr),
    .wdata(wdata),

    .rdata(rdata),

    .energy_threshold(energy_threshold),
    .variance_threshold(variance_threshold),
    .peak_threshold(peak_threshold)
);

endmodule
