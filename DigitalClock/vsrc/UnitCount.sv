/*
Module for each time unit (e.g. Seconds)
*/

`timescale 1ns/1ps
module UnitCount #(parameter digitUpCount = 9)(
  input clk,
  input reg [3:0] loadIn,
  input loadCmd,
  input rst,
  input en,
  output reg [3:0] unitTime,
  output wire counterOverflow
);

wire rollover;
reg [3:0] localDigit;

assign unitTime = localDigit;

/* if local digit is digitUpCount, clear to 0, else
  continue to count */
assign rollover = (localDigit == digitUpCount) ? 1'b1 : 1'b0;
assign counterOverflow = rollover;

always @ (posedge clk) begin
  /* unitTime should be cleared when nClr is low (active low) */
  if(rst) begin
    localDigit <= 0;
  end else begin
    /* Increment unitTime at posedge of every clk input */
    if(loadCmd) begin
      /* unitTime should load val to that of loadIn 
      reg when nLoad is low (active low)*/
      localDigit <= loadIn;
    end else if(en) begin
      if(rollover == 0) begin
        localDigit <= localDigit+1;
      end else begin
        localDigit <= 0;
      end
    end else begin
      localDigit <= localDigit; 
    end

  end
end


endmodule
