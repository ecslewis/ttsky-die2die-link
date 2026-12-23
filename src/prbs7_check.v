module prbs7_check(
  input wire clk,
  input wire rst_n,
  input wire en,
  input wire clear,
  input wire bit_in,
  output reg[7:0] errors
);
  
reg [6:0] h;     
reg [2:0] n;  //bits valid
wire expected = h[6] ^ h[5]; //we expect what the generator sent since h=s ideally
wire stuck = (h==7'd0);
wire wrong    = (bit_in != expected) || stuck;
  
always @(posedge clk) begin
  if (!rst_n || clear) begin
      h <= 7'd0;
    n <= 3'd0;
    errors <= 7'd0;
  end
  else if (en) begin
      h <={h[5:0],bit_in};
    if (n!=3'd7)
      n<= n+1;
    else if (wrong && errors!=8'd255)
   		errors<=errors+1;
end
end
  
endmodule
