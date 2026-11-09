`include "time_reg.sv"
`include "pc.sv"
`include "mem.sv"
`include "ula.sv"
`include "controler.sv"
`include "top_level.sv"

module tb();
  reg clk, rst;
  integer i, j;
  reg [7:0] base;                 // endereço da linha (usar reg garante 2 dígitos no %h)

  top_level dut(.clk(clk), .rst(rst));

  initial clk = 0;
  always #1 clk = ~clk;

  // uma linha por instrução (no início de T0)
  always @(negedge clk)
    if (!rst && dut.controler_inst.time_reg_[0] === 1'b1)
      $display("%4t | PC=%h | AC=%h | N=%b Z=%b",
               $time, dut.pc_inst.address_out, dut.ula_inst.AC_out, dut.ula_inst.N, dut.ula_inst.Z);

  initial begin
    $dumpfile("neander.vcd");
    $dumpvars;
    rst = 1; repeat (2) @(posedge clk); rst <= 0;
    #400;

    $display("FINAL: AC=%h Z=%b N=%b mem82=%h mem84=%h",
             dut.ula_inst.AC_out, dut.ula_inst.Z, dut.ula_inst.N,
             dut.memory_inst.memory_array[8'h82], dut.memory_inst.memory_array[8'h84]);

    // ===== Dump da memória: uma linha por 16 endereços =====
    $display("");
    $display("===== MEMORIA (hex) =====");
    $display("     00 01 02 03 04 05 06 07 08 09 0a 0b 0c 0d 0e 0f");
    for (i = 0; i < 16; i = i + 1) begin
      base = i * 16;
      $write("%h:  ", base);
      for (j = 0; j < 16; j = j + 1)
        $write("%h ", dut.memory_inst.memory_array[i*16 + j]);
      $write("\n");
    end

    // Salva a memória em arquivo (posições nunca escritas aparecem como xx)
    $writememh("saida.hex", dut.memory_inst.memory_array);

    $finish;
  end
endmodule