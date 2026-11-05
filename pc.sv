module pc (
    input   wire            clk, rst, carga_PC, incre_PC,
    input   wire    [7:0]   address_in,
    output  reg     [7:0]   address_out
);
    
    always @(posedge clk) begin 
        if (rst) begin
            address_out <= 8'b0;
        end else if (carga_PC) begin
            address_out <= address_in;
        end else if (incre_PC) begin
            address_out <= address_out + 8'd1;
        end else begin
            address_out <= address_out;
        end
    end

endmodule