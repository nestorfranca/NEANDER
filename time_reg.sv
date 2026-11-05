module time_reg(
    input   wire            clk, goto,
    output  reg     [7:0]   reg_out
);

    always @(posedge clk) begin
        reg_out[0]   <= goto | reg_out[7];                 // topo: OR com a realimentação
        reg_out[7:1] <= reg_out[6:0] & {7{~goto}};         // demais: AND com NOT goto
    end

endmodule