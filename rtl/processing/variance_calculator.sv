module variance_calculator
#(
    parameter DATA_WIDTH = 12
)
(
    input  logic [DATA_WIDTH+3:0] average,

    input logic [DATA_WIDTH-1:0] w0,
    input logic [DATA_WIDTH-1:0] w1,
    input logic [DATA_WIDTH-1:0] w2,
    input logic [DATA_WIDTH-1:0] w3,
    input logic [DATA_WIDTH-1:0] w4,
    input logic [DATA_WIDTH-1:0] w5,
    input logic [DATA_WIDTH-1:0] w6,
    input logic [DATA_WIDTH-1:0] w7,

    output logic [31:0] variance
);

logic signed [15:0] d0,d1,d2,d3,d4,d5,d6,d7;
logic [31:0] sum;

always_comb
begin

 d0 = $signed({4'b0,w0}) - $signed(average);
d1 = $signed({4'b0,w1}) - $signed(average);
d2 = $signed({4'b0,w2}) - $signed(average);
d3 = $signed({4'b0,w3}) - $signed(average);
d4 = $signed({4'b0,w4}) - $signed(average);
d5 = $signed({4'b0,w5}) - $signed(average);
d6 = $signed({4'b0,w6}) - $signed(average);
d7 = $signed({4'b0,w7}) - $signed(average);

    sum =
          d0*d0
        + d1*d1
        + d2*d2
        + d3*d3
        + d4*d4
        + d5*d5
        + d6*d6
        + d7*d7;

    variance = sum >> 3;

end

endmodule
