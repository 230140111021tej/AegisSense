`timescale 1ns/1ps

module address_decoder_tb;

logic [7:0] addr;


logic control_sel;
logic status_sel;
logic config_sel;
logic data_sel;

logic threshold_sel;
logic window_sel;

logic int_enable_sel;
logic int_status_sel;

address_decoder dut(
    .addr(addr),

    .sel_control(control_sel),
.sel_status(status_sel),
.sel_config(config_sel),
.sel_data(data_sel),

.sel_threshold(threshold_sel),
.sel_window(window_sel),

.sel_int_enable(int_enable_sel),
.sel_int_status(int_status_sel)
);

task check;

input [7:0] address;

begin

    addr = address;

    #1;

    $display("-------------------------------------");
    $display("ADDR = %h", addr);
   $display("CTRL=%0d STAT=%0d CFG=%0d DATA=%0d",
         control_sel,status_sel,config_sel,data_sel);

$display("THR=%0d WIN=%0d IE=%0d IS=%0d",
         threshold_sel,window_sel,int_enable_sel,int_status_sel);

    #9;

end

endtask

initial begin

    check(8'h00);
    check(8'h04);
    check(8'h08);
    check(8'h0C);
    check(8'h10);
    check(8'h14);
    check(8'h18);
    check(8'h1C);
    check(8'h30);

    $finish;

end

endmodule
