module event_detector
(
    input  logic event_detected,
    input  logic [31:0] energy,
    input  logic [31:0] variance,

    output logic [2:0] event_type
);

localparam NONE      = 3'd0;
localparam SPEECH    = 3'd1;
localparam VIBRATION = 3'd2;
localparam IMPACT    = 3'd3;

always_comb
begin

    event_type = NONE;

    if(event_detected)
    begin

        if(energy > 3000)
            event_type = SPEECH;

        else if(variance > 100)
            event_type = VIBRATION;

        else
            event_type = IMPACT;

    end

end

endmodule
