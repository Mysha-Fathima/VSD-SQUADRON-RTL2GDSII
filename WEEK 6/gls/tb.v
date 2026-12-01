`timescale 1ns/1ps
module tb;
  reg in = 0, resetb = 1;
  reg [2:0] N = 3'd2;
  wire out;
  integer cnt = 0, counting = 0;
  clock_div dut(.in(in), .N(N), .resetb(resetb), .out(out));
  always #5 in = ~in;
  always @(posedge out) if (counting) cnt = cnt + 1;
  task run(input [2:0] n);
    integer exp, d;
    begin
      counting = 0; resetb = 0; N = n;
      repeat (5) @(posedge in);
      resetb = 1;
      repeat (40) @(posedge in);
      cnt = 0; counting = 1;
      repeat (200) @(posedge in);
      counting = 0;
      exp = 200 / n; d = cnt - exp; if (d < 0) d = -d;
      if (d <= 1) $display("Monitor: N=%0d edges=%0d expected=%0d PASS", n, cnt, exp);
      else        $display("Monitor: N=%0d edges=%0d expected=%0d FAIL", n, cnt, exp);
    end
  endtask
  initial begin
    $dumpfile("clock_div.vcd"); $dumpvars(0, tb);
    run(3'd2); run(3'd3); run(3'd4);
    $display("Monitor: clock_div test finished");
    $finish;
  end
endmodule
