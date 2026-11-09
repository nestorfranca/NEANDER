`include "time_reg.sv"
`include "pc.sv"
`include "mem.sv"
`include "ula.sv"
`include "controler.sv"
`include "top_level.sv"

module tb();
  reg clk, rst;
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
    $finish;
  end
endmodule