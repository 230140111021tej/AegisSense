module sensor_interface
#(
    parameter SAMPLE_WIDTH = 12
)
(
    input  logic                     clk,
    input  logic                     rst_n,

    input  logic                     sample_valid,
    input  logic [SAMPLE_WIDTH-1:0]  sample_in,

    output logic                     fifo_wr_en,
    output logic [SAMPLE_WIDTH-1:0]  fifo_data
);

always_ff @(posedge clk or negedge rst_n)
begin

    if(!rst_n)
    begin
        fifo_wr_en <= 1'b0;
        fifo_data  <= '0;
    end
    else
    begin
        fifo_wr_en <= sample_valid;

        if(sample_valid)
            fifo_data <= sample_in;
    end

end

endmodule
