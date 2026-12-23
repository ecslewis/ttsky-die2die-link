`timescale 1ns/1ps
module tb;
  reg clk = 0, rst_n = 0, en = 0;
  wire b;
  prbs7_gen dut (.clk(clk), .rst_n(rst_n), .en(en), .bit_out(b));

  always #4 clk = ~clk;          // clock: flips every 4 ns

  reg [0:39] seen;
  integer i;
  initial begin
    $dumpfile("dump.vcd"); $dumpvars(0, tb);
    repeat (2) @(negedge clk);   // hold reset for 2 ticks
    rst_n = 1; en = 1;           // let it run
    for (i = 0; i < 40; i = i + 1) begin
      seen[i] = b;
      @(negedge clk);
    end
    $display("got  %b", seen);
    $display("want 1111111000000100000110000101000111100100");
    if (seen === 40'b1111111000000100000110000101000111100100)
      $display("PASS"); else $display("FAIL");
    $finish;
  end
endmodule
