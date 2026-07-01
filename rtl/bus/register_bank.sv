module register_bank
#(
    parameter ADDR_WIDTH = 8,
    parameter DATA_WIDTH = 32
)
(
    input  logic                     clk,
    input  logic                     rst_n,

    input  logic                     wr_en,
    input  logic                     rd_en,

    input  logic [ADDR_WIDTH-1:0]    addr,
    input  logic [DATA_WIDTH-1:0]    wdata,

    output logic [DATA_WIDTH-1:0]    rdata,

    // Programmable Threshold Registers
    output logic [31:0] energy_threshold,
    output logic [31:0] variance_threshold,
    output logic [11:0] peak_threshold
);

//////////////////////////////////////////////////////////
// Threshold Registers
//////////////////////////////////////////////////////////

always_ff @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        // Default values after reset
        energy_threshold   <= 32'd3000;
        variance_threshold <= 32'd100;
        peak_threshold     <= 12'd25;
    end

    else if(wr_en)
    begin

        case(addr)

            // Threshold Register Block

            8'h10:
                energy_threshold <= wdata;

            8'h14:
                variance_threshold <= wdata;

            8'h18:
                peak_threshold <= wdata[11:0];

            default:
                ;

        endcase

    end
end

//////////////////////////////////////////////////////////
// Read Logic
//////////////////////////////////////////////////////////

always_comb
begin

    rdata = 32'd0;

    if(rd_en)
    begin

        case(addr)

            8'h10:
                rdata = energy_threshold;

            8'h14:
                rdata = variance_threshold;

            8'h18:
                rdata = {20'd0, peak_threshold};

            default:
                rdata = 32'd0;

        endcase

    end

end

endmodule
