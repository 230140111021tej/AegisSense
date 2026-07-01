module sample_fifo
#(
    parameter DATA_WIDTH = 12,
    parameter DEPTH      = 16,
    parameter ADDR_WIDTH = 4
)
(
    input  logic clk,
    input  logic rst_n,

    input  logic wr_valid,
    input  logic [DATA_WIDTH-1:0] wr_data,

    input  logic rd_ready,

    output logic rd_valid,
    output logic [DATA_WIDTH-1:0] rd_data,

    output logic full,
    output logic empty,
    output logic [ADDR_WIDTH:0] level
);

logic [DATA_WIDTH-1:0] mem [0:DEPTH-1];

logic [ADDR_WIDTH-1:0] wr_ptr;
logic [ADDR_WIDTH-1:0] rd_ptr;

always_ff @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        wr_ptr <= '0;
        rd_ptr <= '0;
        level  <= '0;
        rd_data <= '0;
    end
    else
    begin
        if(wr_valid && !full)
        begin
            mem[wr_ptr] <= wr_data;
            wr_ptr <= wr_ptr + 1'b1;
            level <= level + 1'b1;
        end

        if(rd_ready && !empty)
        begin
            rd_data <= mem[rd_ptr];
            rd_ptr <= rd_ptr + 1'b1;
            level <= level - 1'b1;
        end
    end
end

assign empty = (level == 0);
assign full  = (level == DEPTH);
assign rd_valid = !empty;

endmodule
