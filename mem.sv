module memory (
    input   wire            clk, rst, read, write,
    input   wire            sel, carga_RDM, carga_REM,
    input   wire    [7:0]   address_in, data_in,
    output  wire    [7:0]   data_out
);

    reg [7:0] memory_array [0:255];
    reg [7:0] RDM, REM;

    initial $readmemh("program.hex", memory_array);

    // REM: recebe o PC (sel=0) ou o RDM (sel=1); confira com o diagrama
    always @(posedge clk) begin
        if (rst) begin
                    REM <= 8'b0;
                end
        else if (carga_REM) begin
                    REM <= sel ? RDM : address_in;
                end
    end

    // RDM: lê da memória com read, ou recebe o AC com carga_RDM
    always @(posedge clk) begin
        if (rst) begin           
                    RDM <= 8'b0;
                end
        else if (read) begin
                    RDM <= memory_array[REM];
                end
        else if (carga_RDM) begin
                    RDM <= data_in;
                end
    end

    // Escrita: grava RDM no endereço REM
    always @(posedge clk) begin
        if (write) memory_array[REM] <= RDM;
    end

    assign data_out = RDM;

endmodule