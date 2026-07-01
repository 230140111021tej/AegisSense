module window_buffer
#(
    parameter DATA_WIDTH = 12,
    parameter WINDOW_SIZE = 8
)
(
    input  logic clk,
    input  logic rst_n,

    input  logic sample_valid,
    input  logic [DATA_WIDTH-1:0] sample,

    output logic window_ready,

    output logic [DATA_WIDTH-1:0] w0,
    output logic [DATA_WIDTH-1:0] w1,
    output logic [DATA_WIDTH-1:0] w2,
    output logic [DATA_WIDTH-1:0] w3,
    output logic [DATA_WIDTH-1:0] w4,
    output logic [DATA_WIDTH-1:0] w5,
    output logic [DATA_WIDTH-1:0] w6,
    output logic [DATA_WIDTH-1:0] w7
);

logic [DATA_WIDTH-1:0] buffer[0:WINDOW_SIZE-1];

logic [3:0] count;

integer i;

always_ff @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        count <= 0;
        window_ready <= 0;

        for(i=0;i<WINDOW_SIZE;i=i+1)
            buffer[i] <= 0;
    end
    else if(sample_valid)
    begin
        for(i=0;i<WINDOW_SIZE-1;i=i+1)
            buffer[i] <= buffer[i+1];

        buffer[WINDOW_SIZE-1] <= sample;

        if(count < WINDOW_SIZE)
            count <= count + 1;

        window_ready <= (count >= WINDOW_SIZE-1);
    end
end

assign w0 = buffer[0];
assign w1 = buffer[1];
assign w2 = buffer[2];
assign w3 = buffer[3];
assign w4 = buffer[4];
assign w5 = buffer[5];
assign w6 = buffer[6];
assign w7 = buffer[7];

endmodule
