module adaptive_threshold_engine
(
    input  logic [31:0] energy,
    input  logic [31:0] variance,
    input  logic [11:0] peak,

    input  logic [31:0] energy_threshold,
    input  logic [31:0] variance_threshold,
    input  logic [11:0] peak_threshold,

    output logic event_detected
);

always_comb
begin

    event_detected = 0;

    if(energy  > energy_threshold)
        event_detected = 1;

    if(variance > variance_threshold)
        event_detected = 1;

    if(peak > peak_threshold)
        event_detected = 1;

end

endmodule
