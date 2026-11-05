module lab_final(
    input   wire            clk/*Clock*/, rst/*Reset*/,
    input   wire    [7:0]   AC_in/*X*/, RDM/*Y*/,
    input   wire    [2:0]   opcode/*(sel_ula)Sinal de controle enviado do controlador*/,
    input   wire            carga_AC/*Sinal do controlador que habilita gravar o dado no registrado AC*/,
    input   wire            carga_NZ/*Sinal do controlador que verifica se o resultado da ULA é negativo e zero*/,
    output  reg     [7:0]   AC_out/*Acumulador de saida*/,
    output  wire            N/*Bit de sinal que indica que o resultado é negativo quando for 1*/,
    output  wire            Z/*Bit de sinal que indica que o resutlado é zera*/
);

    reg  [7:0] ula_out;

    // Combinacional
    always @(*) begin

        case (opcode)
            /*4'b0001 : ula_out = AC_in;          /*Operação STA - armazena na memória o valor de AC*/
            4'b001 : ula_out = RDM;            /*Operação LDA - carrega em AC o valor da memória*/
            4'b010 : ula_out = AC_in + RDM;    /*Operação ADD - soma o valor de AC com o valor de RDM*/
            4'b011 : ula_out = AC_in | RDM;    /*Operação OR  - faz um ou bit a bit com valor de AC e de RDM*/
            4'b100 : ula_out = AC_in & RDM;    /*Operação AND - faz um and bit a bit com valor de AC e de RDM*/
            4'b101 : ula_out = ~AC_in;         /*Operação NOT - inverte o valor de AC*/
            4'b110 : ula_out = AC_in - RDM;    /*Operação SUB - subtrai o valor de AC com o valor de RDM*/ //Nao implementado
            default: begin
                        ula_out  = AC_in;       /*Caso o opcade seja invalido, mantém o valor de AC*/
                    end
        endcase

    end

    // Sequencial 
    always @(posedge clk ) begin

        if (rst) begin
            AC_out <= 8'b0;             /*Reseta o valor de AC*/
        end else if (carga_AC) begin
            AC_out <= ula_out;          /*Carrega o resultado da ULA em AC*/
        end

    end

    // Sequencial
    always @(posedge clk ) begin

        if (rst) begin
            Z <= 1'b0;                  /*Reseta Z*/
            N <= 1'b0;                  /*Reseta N*/
        end else if (carga_NZ) begin
            N <= ula_out[7];            /*Carrega o bit mais significativo para N*/
            Z <= (ula_out == 8'b0);     /*Compara se o resultado da ULA é zero*/    
        end

    end

endmodule