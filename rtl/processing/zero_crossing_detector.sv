module zero_crossing_detector
#(
    parameter DATA_WIDTH = 12,
    parameter MID_LEVEL  = 2048
)
(
    input  logic [DATA_WIDTH-1:0] w0,
    input  logic [DATA_WIDTH-1:0] w1,
    input  logic [DATA_WIDTH-1:0] w2,
    input  logic [DATA_WIDTH-1:0] w3,
    input  logic [DATA_WIDTH-1:0] w4,
    input  logic [DATA_WIDTH-1:0] w5,
    input  logic [DATA_WIDTH-1:0] w6,
    input  logic [DATA_WIDTH-1:0] w7,

    output logic [3:0] zero_crossings
);

logic s0,s1,s2,s3,s4,s5,s6,s7;

always_comb
begin

    s0 = (w0 >= MID_LEVEL);
    s1 = (w1 >= MID_LEVEL);
    s2 = (w2 >= MID_LEVEL);
    s3 = (w3 >= MID_LEVEL);
    s4 = (w4 >= MID_LEVEL);
    s5 = (w5 >= MID_LEVEL);
    s6 = (w6 >= MID_LEVEL);
    s7 = (w7 >= MID_LEVEL);

    zero_crossings = 0;

    if(s0 != s1) zero_crossings++;
    if(s1 != s2) zero_crossings++;
    if(s2 != s3) zero_crossings++;
    if(s3 != s4) zero_crossings++;
    if(s4 != s5) zero_crossings++;
    if(s5 != s6) zero_crossings++;
    if(s6 != s7) zero_crossings++;

end

endmodule
