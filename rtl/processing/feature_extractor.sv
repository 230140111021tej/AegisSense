module feature_extractor
#(
    parameter DATA_WIDTH = 12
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

    output logic [DATA_WIDTH-1:0] peak,
    output logic [DATA_WIDTH-1:0] minimum,
    output logic [DATA_WIDTH-1:0] peak_to_peak,
    output logic [DATA_WIDTH+3:0] average
);

logic [DATA_WIDTH+3:0] sum;

always_comb
begin

    //-------------------------
    // Initialize
    //-------------------------

    peak    = w0;
    minimum = w0;

    //-------------------------
    // Peak
    //-------------------------

    if(w1 > peak) peak = w1;
    if(w2 > peak) peak = w2;
    if(w3 > peak) peak = w3;
    if(w4 > peak) peak = w4;
    if(w5 > peak) peak = w5;
    if(w6 > peak) peak = w6;
    if(w7 > peak) peak = w7;

    //-------------------------
    // Minimum
    //-------------------------

    if(w1 < minimum) minimum = w1;
    if(w2 < minimum) minimum = w2;
    if(w3 < minimum) minimum = w3;
    if(w4 < minimum) minimum = w4;
    if(w5 < minimum) minimum = w5;
    if(w6 < minimum) minimum = w6;
    if(w7 < minimum) minimum = w7;

    //-------------------------
    // Sum
    //-------------------------

sum =
    {4'b0, w0} +
    {4'b0, w1} +
    {4'b0, w2} +
    {4'b0, w3} +
    {4'b0, w4} +
    {4'b0, w5} +
    {4'b0, w6} +
    {4'b0, w7};
    average = sum >> 3;

    peak_to_peak = peak - minimum;

end

endmodule
