module train(
  input wire clk,
  input wire rst_n,
  input wire start,
  input wire[7:0] errors,
  output reg[4:0] setting,
  output reg clear,
  output reg done,
  output reg fail
);

localparam IDLE  = 3'd0;//3 bits wide decimal value 0
localparam SET   = 3'd1;
localparam WAIT  = 3'd2;
localparam COUNT = 3'd3;//3 bits wide decimal value 3
localparam SAVE  = 3'd4;
localparam PICK  = 3'd5;//3 bits wide decimal value 5

reg [2:0] state;
reg [4:0] first;
reg [4:0] last;
reg found;
reg [7:0] timer;
reg [4:0] run;
reg inrun;
wire [4:0] from = inrun ? run : setting;

always @(posedge clk) begin
  if (!rst_n) begin
    state <= IDLE;
    clear <= 1;
 
  {run,inrun,setting,first,last,found,timer,done,fail} <=0;
  end
  else begin
    case (state)
      IDLE: begin
        if (start) begin
          {setting,found,done,fail,inrun} <=0;
          state <= SET;
      end
      end
      SET: begin
        clear <= 1;
        timer <=0;
        state <= WAIT;
      end
      WAIT: begin
        timer<=timer+1;
        if (timer ==15) begin
          clear<=0;
          timer<=0;
          state<=COUNT;
        end
      end
      COUNT: begin
        timer <= timer+1;
        if (timer==255) begin
          state <=SAVE;
        end
      end
      SAVE: begin
        if (!errors) begin
          run <=from;
          inrun <=1;
          if (!found || (setting - from) > (last - first)) begin
            first <= from;
            last<=setting;
            found<=1;
          end
        end
        else begin
        inrun<=0;
        end
        
        if (setting != 31) begin
          setting <= setting + 1;
          state <= SET;
        end
        else begin
          state <= PICK;
        end
      end
      PICK: begin
        if (found) begin
          setting <= (first+last)/2;
          done <=1;
        end
        else begin
          fail <=1;
        end
        state <=IDLE;
      end
      
    endcase
  end
end
endmodule
