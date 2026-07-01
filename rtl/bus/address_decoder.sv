module address_decoder
#(
    parameter ADDR_WIDTH = 8
)
(
    input  logic [ADDR_WIDTH-1:0] addr,

    output logic sel_control,
    output logic sel_status,
    output logic sel_config,
    output logic sel_data,

    output logic sel_threshold,
    output logic sel_window,

    output logic sel_int_enable,
    output logic sel_int_status
);

always_comb begin

    sel_control    = 1'b0;
    sel_status     = 1'b0;
    sel_config     = 1'b0;
    sel_data       = 1'b0;
    sel_threshold  = 1'b0;
    sel_window     = 1'b0;
    sel_int_enable = 1'b0;
    sel_int_status = 1'b0;

    unique case(addr)

        8'h00: sel_control    = 1'b1;
        8'h04: sel_status     = 1'b1;
        8'h08: sel_config     = 1'b1;
        8'h0C: sel_data       = 1'b1;

        8'h10: sel_threshold  = 1'b1;
        8'h14: sel_window     = 1'b1;

        8'h18: sel_int_enable = 1'b1;
        8'h1C: sel_int_status = 1'b1;

        default: ;

    endcase

end

endmodule
