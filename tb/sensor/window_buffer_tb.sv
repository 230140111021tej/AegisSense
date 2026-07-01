`timescale 1ns/1ps

module window_buffer_tb;

logic clk;
logic rst_n;

logic sample_valid;
logic [11:0] sample;

logic ready;

logic [11:0] w0,w1,w2,w3,w4,w5,w6,w7;

window_buffer dut(
    .clk(clk),
    .rst_n(rst_n),
    .sample_valid(sample_valid),
    .sample(sample),
    .window_ready(ready),
    .w0(w0),.w1(w1),.w2(w2),.w3(w3),
    .w4(w4),.w5(w5),.w6(w6),.w7(w7)
);

always #5 clk=~clk;

integer i;

initial begin

    clk=0;
    rst_n=0;
    sample_valid=0;
    sample=0;

    #20;
    rst_n=1;

    for(i=1;i<=10;i=i+1)
    begin
        @(posedge clk);
        sample_valid=1;
        sample=i;
    end

    @(posedge clk);

    sample_valid=0;

    $display("--------------------------------");
    $display("READY=%0d",ready);
    $display("%0d %0d %0d %0d %0d %0d %0d %0d",
             w0,w1,w2,w3,w4,w5,w6,w7);
    $display("--------------------------------");

    $finish;

end

endmodule
