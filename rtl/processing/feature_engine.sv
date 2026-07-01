module feature_engine
#(
    parameter DATA_WIDTH = 12
)
(
    input logic [DATA_WIDTH-1:0] w0,
    input logic [DATA_WIDTH-1:0] w1,
    input logic [DATA_WIDTH-1:0] w2,
    input logic [DATA_WIDTH-1:0] w3,
    input logic [DATA_WIDTH-1:0] w4,
    input logic [DATA_WIDTH-1:0] w5,
    input logic [DATA_WIDTH-1:0] w6,
    input logic [DATA_WIDTH-1:0] w7,

    output logic [DATA_WIDTH-1:0] peak,
    output logic [DATA_WIDTH-1:0] minimum,
    output logic [DATA_WIDTH-1:0] peak_to_peak,

    output logic [15:0] average,

    output logic [31:0] energy,
    output logic [31:0] variance,
    output logic [31:0] mean_square,

    output logic [3:0] zero_crossings
);

feature_extractor feature_inst
(
    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7),

    .peak(peak),
    .minimum(minimum),
    .peak_to_peak(peak_to_peak),
    .average(average)
);

energy_calculator energy_inst
(
    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7),

    .energy(energy)
);

variance_calculator variance_inst
(
    .average(average),

    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7),

    .variance(variance)
);

rms_accumulator rms_inst
(
    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7),

    .mean_square(mean_square)
);

zero_crossing_detector zc_inst
(
    .w0(w0),
    .w1(w1),
    .w2(w2),
    .w3(w3),
    .w4(w4),
    .w5(w5),
    .w6(w6),
    .w7(w7),

    .zero_crossings(zero_crossings)
);

endmodule
