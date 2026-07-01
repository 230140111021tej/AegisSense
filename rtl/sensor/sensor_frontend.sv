module sensor_frontend
#(
    parameter SAMPLE_WIDTH = 12
)
(
    input  logic clk,
    input  logic rst_n,

    input  logic sample_valid,
    input  logic [SAMPLE_WIDTH-1:0] sample_in,

    output logic window_ready,

    output logic [SAMPLE_WIDTH-1:0] w0,
    output logic [SAMPLE_WIDTH-1:0] w1,
    output logic [SAMPLE_WIDTH-1:0] w2,
    output logic [SAMPLE_WIDTH-1:0] w3,
    output logic [SAMPLE_WIDTH-1:0] w4,
    output logic [SAMPLE_WIDTH-1:0] w5,
    output logic [SAMPLE_WIDTH-1:0] w6,
    output logic [SAMPLE_WIDTH-1:0] w7
);

logic fifo_wr_en;
logic [SAMPLE_WIDTH-1:0] fifo_data;

sensor_interface sensor_if
(
    .clk(clk),
    .rst_n(rst_n),

    .sample_valid(sample_valid),
    .sample_in(sample_in),

    .fifo_wr_en(fifo_wr_en),
    .fifo_data(fifo_data)
);

window_buffer window_inst
(
    .clk(clk),
    .rst_n(rst_n),

    .sample_valid(fifo_wr_en),
    .sample(fifo_data),

    .window_ready(window_ready),

    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7)
);

endmodule
