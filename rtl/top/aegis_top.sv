module aegis_top
(
    input  logic clk,
    input  logic rst_n,

    input  logic sample_valid,
    input  logic [11:0] sample_in,

    output logic irq
);

/////////////////////////////////////////////////////////
// Internal Signals
/////////////////////////////////////////////////////////

logic fifo_wr_en;
logic [11:0] fifo_data;

logic rd_valid;
logic [11:0] rd_data;

logic fifo_full;
logic fifo_empty;
logic [4:0] fifo_level;

logic [11:0] peak;
logic [11:0] minimum;
logic [11:0] peak_to_peak;

logic [15:0] average;

logic [31:0] energy;
logic [31:0] variance;
logic [31:0] mean_square;

logic [3:0] zero_crossings;

logic event_detected;
logic [2:0] event_type;
logic [31:0] energy_threshold;
logic [31:0] variance_threshold;
logic [11:0] peak_threshold;

/////////////////////////////////////////////////////////
// Sensor Interface
/////////////////////////////////////////////////////////

sensor_interface sensor_if
(
    .clk(clk),
    .rst_n(rst_n),

    .sample_valid(sample_valid),
    .sample_in(sample_in),

    .fifo_wr_en(fifo_wr_en),
    .fifo_data(fifo_data)
);

/////////////////////////////////////////////////////////
// Sample FIFO
/////////////////////////////////////////////////////////

sample_fifo fifo
(
    .clk(clk),
    .rst_n(rst_n),

    .wr_valid(fifo_wr_en),
    .wr_data(fifo_data),

    .rd_ready(!fifo_empty),

    .rd_valid(rd_valid),
    .rd_data(rd_data),

    .full(fifo_full),
    .empty(fifo_empty),
    .level(fifo_level)
);


apb_subsystem apb_subsys
(
    .PCLK(clk),
    .PRESETn(rst_n),

    .PSEL(1'b0),
    .PENABLE(1'b0),
    .PWRITE(1'b0),

    .PADDR(8'd0),
    .PWDATA(32'd0),

    .PRDATA(),
    .PREADY(),

    .energy_threshold(energy_threshold),
    .variance_threshold(variance_threshold),
    .peak_threshold(peak_threshold)
);

/////////////////////////////////////////////////////////
// Feature Pipeline
/////////////////////////////////////////////////////////

feature_pipeline pipeline
(
    .clk(clk),
    .rst_n(rst_n),

    .sample(rd_data),

    .peak(peak),
    .minimum(minimum),
    .peak_to_peak(peak_to_peak),

    .average(average),

    .energy(energy),
    .variance(variance),
    .mean_square(mean_square),

    .zero_crossings(zero_crossings)
);

/////////////////////////////////////////////////////////
// Adaptive Threshold
/////////////////////////////////////////////////////////

adaptive_threshold_engine threshold_engine
(
    .energy(energy),
    .variance(variance),
    .peak(peak),

  .energy_threshold(energy_threshold),
.variance_threshold(variance_threshold),
.peak_threshold(peak_threshold),
    .event_detected(event_detected)
);

/////////////////////////////////////////////////////////
// Event Detector
/////////////////////////////////////////////////////////

event_detector detector
(
    .event_detected(event_detected),

    .energy(energy),
    .variance(variance),

    .event_type(event_type)
);

/////////////////////////////////////////////////////////

assign irq = (event_type != 3'd0);

endmodule
