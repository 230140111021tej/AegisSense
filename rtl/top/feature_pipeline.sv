module feature_pipeline
(
    input  logic clk,
    input  logic rst_n,

    input  logic [11:0] sample,

    output logic [11:0] peak,
    output logic [11:0] minimum,
    output logic [11:0] peak_to_peak,

    output logic [15:0] average,

    output logic [31:0] energy,
    output logic [31:0] variance,
    output logic [31:0] mean_square,

    output logic [3:0] zero_crossings
);

feature_engine feature_engine_inst
(
    .w0(sample),
    .w1(sample),
    .w2(sample),
    .w3(sample),
    .w4(sample),
    .w5(sample),
    .w6(sample),
    .w7(sample),

    .peak(peak),
    .minimum(minimum),
    .peak_to_peak(peak_to_peak),

    .average(average),

    .energy(energy),
    .variance(variance),
    .mean_square(mean_square),

    .zero_crossings(zero_crossings)
);

endmodule
