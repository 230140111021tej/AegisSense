module rms_accumulator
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

    output logic [31:0] mean_square
);

logic [23:0] s0,s1,s2,s3,s4,s5,s6,s7;
logic [31:0] sum;

always_comb
begin

    s0 = w0*w0;
    s1 = w1*w1;
    s2 = w2*w2;
    s3 = w3*w3;
    s4 = w4*w4;
    s5 = w5*w5;
    s6 = w6*w6;
    s7 = w7*w7;

    sum =
          {8'b0,s0}
        + {8'b0,s1}
        + {8'b0,s2}
        + {8'b0,s3}
        + {8'b0,s4}
        + {8'b0,s5}
        + {8'b0,s6}
        + {8'b0,s7};

    mean_square = sum >> 3;

end

endmodule
