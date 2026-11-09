module top_level (input wire clk, rst);
    wire carga_REM, incre_PC, sel, carga_RDM, read, write;
    wire carga_AC, carga_NZ, carga_PC, N, Z;
    wire [2:0] ULAop;
    wire [7:0] RDM, AC, PC;

    controler controler_inst (
        .clk(clk), .rst(rst), .N(N), .Z(Z), .instruction(RDM), .ULAop(ULAop),
        .carga_REM(carga_REM), .incre_PC(incre_PC), .sel(sel), .carga_RDM(carga_RDM),
        .read(read), .write(write), .carga_AC(carga_AC), .carga_NZ(carga_NZ), .carga_PC(carga_PC)
    );

    memory memory_inst (
        .clk(clk), .rst(rst), .read(read), .write(write), .sel(sel),
        .carga_RDM(carga_RDM), .carga_REM(carga_REM),
        .address_in(PC), .data_in(AC), .data_out(RDM)
    );

    pc pc_inst (
        .clk(clk), .rst(rst), .incre_PC(incre_PC), .carga_PC(carga_PC),
        .address_in(RDM), .address_out(PC)
    );

    ula ula_inst (                      // nome do módulo conforme você renomear
        .clk(clk), .rst(rst), .AC_in(AC), .RDM(RDM), .opcode(ULAop),
        .carga_AC(carga_AC), .carga_NZ(carga_NZ),
        .AC_out(AC), .N(N), .Z(Z)
    );
endmodule