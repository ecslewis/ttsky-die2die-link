// PRBS7 pattern generator: 7 flip-flops and 1 XOR
module prbs7_gen(
  input wire clk,
  input wire rst_n,
  input wire en,
  output wire bit_out);

  reg [6:0] s;

  always @(posedge clk) begin
    if (!rst_n)
      s <= 7'b1111111; //reset
    else if (en)
      s <= {s[5:0], s[6] ^ s[5]};
  end

  assign bit_out = s[6];

endmodule
