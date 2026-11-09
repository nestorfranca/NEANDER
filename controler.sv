module controler (
    input   wire            clk/**/,
    input   wire            rst/**/,
    input   wire            N/**/, Z/**/,
    input   wire    [7:0]   instruction/**/,
    output  reg     [2:0]   ULAop/**/,
    output  wire            carga_REM, incre_PC, sel, carga_RDM,
    output  wire            read, write,
    output  wire            carga_AC, carga_NZ, carga_PC
);
    

    // Registrador de tempo (RT)
    wire [7:0] time_reg_;
    wire       goto, carga_RI;
    time_reg time_reg_inst (
        .clk(clk),
        .goto(goto),
        .reg_out(time_reg_)
    );

    assign carga_RI = time_reg_[2];

    // Registrador de instruções (RI)
    reg [3:0] instruction_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            instruction_reg <= 4'b0;
        end else if (carga_RI) begin
            instruction_reg <= instruction[7:4];
        end
    end

    // bit's de estado 
    wire STA, LDA, ADD, OR, AND, NOT, JMP, JN, JZ, NOP, HLT;

    assign NOP = (instruction_reg == 4'b0000);
    assign STA = (instruction_reg == 4'b0001);
    assign LDA = (instruction_reg == 4'b0010);
    assign ADD = (instruction_reg == 4'b0011);
    assign OR  = (instruction_reg == 4'b0100);
    assign AND = (instruction_reg == 4'b0101);
    assign NOT = (instruction_reg == 4'b0110);
    assign JMP = (instruction_reg == 4'b1000);
    assign JN  = (instruction_reg == 4'b1001);
    assign JZ  = (instruction_reg == 4'b1010);
    assign HLT = (instruction_reg == 4'b1111);

    // bits de controle
    wire ULA_Y, ULA_ADD, ULA_OR, ULA_AND, ULA_NOT, ULA_SUB;

    assign carga_REM = time_reg_[0] | time_reg_[3]&(STA | LDA | ADD | OR | AND | JMP | JN&N | JZ&Z) | time_reg_[5]&(STA | LDA | ADD | OR | AND);
    assign incre_PC  = time_reg_[1] | time_reg_[4]&(STA | LDA | ADD | OR | AND) | time_reg_[3]&(JN&~N | JZ&~Z);
    assign sel       = time_reg_[5]&(STA | LDA | ADD | OR | AND);
    assign carga_RDM = time_reg_[6]&STA;
    assign read      = time_reg_[1] | time_reg_[4]&(STA | LDA | ADD | OR | AND | JMP | JN&N | JZ&Z) | time_reg_[6]&(LDA | ADD | OR | AND);
    assign write     = time_reg_[7]&STA;
    assign ULA_Y     = time_reg_[7]&LDA;
    assign ULA_ADD   = time_reg_[7]&ADD;
    assign ULA_OR    = time_reg_[7]&OR; 
    assign ULA_AND   = time_reg_[7]&AND;
    assign ULA_NOT   = time_reg_[3]&NOT;
    assign carga_AC  = time_reg_[7]&(LDA | ADD | OR | AND) | time_reg_[3]&NOT;
    assign carga_NZ  = time_reg_[7]&(LDA | ADD | OR | AND) | time_reg_[3]&NOT;
    assign carga_PC  = time_reg_[5]&(JMP | JN&N | JZ&Z);
    assign goto      = time_reg_[7]&(STA | LDA | ADD | OR | AND) | time_reg_[3]&(NOP | NOT | JN&~N | JZ&~Z) | time_reg_[5]&(JMP | JN&N | JZ&Z) | rst;
<<<<<<< HEAD

=======
   
>>>>>>> b9539d8 (tb)
    always @(*) begin
        case (1'b1)
            ULA_Y   : ULAop = 3'b001;   /*LDA*/
            ULA_ADD : ULAop = 3'b010;   /*ADD*/
            ULA_OR  : ULAop = 3'b011;   /*OR */
            ULA_AND : ULAop = 3'b100;   /*AND*/
            ULA_NOT : ULAop = 3'b101;   /*NOT*/
            default : ULAop = 3'b000;   // Default case
        endcase
    end

endmodule