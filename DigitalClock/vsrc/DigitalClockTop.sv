`timescale 1ns/1ps
module DigitalClockTop(
  input clk,
  input rst,
  input loadCmd,
  input en,
  output reg [3:0] s1,
  output reg [3:0] s2,
  output reg [3:0] m1,
  output reg [3:0] m2,
  output reg [3:0] h1,
  output reg [3:0] h2
);

wire countOverflowS1;
wire countOverflowS2;
wire countOverflowM1;
wire countOverflowM2;
wire countOverflowH1;
wire countOverflowH2;

UnitCount #(.digitUpCount(9)) s1Count (
  .clk(clk), 
  .loadIn(0), 
  .loadCmd(loadCmd),
  .rst(rst), 
  .en(en), 
  .unitTime(s1), 
  .counterOverflow(countOverflowS1));

UnitCount #(.digitUpCount(5)) s2Count (
  .clk(clk), 
  .loadIn(0), 
  .loadCmd(loadCmd),
  .rst(rst), 
  .en(countOverflowS1), 
  .unitTime(s2), 
  .counterOverflow(countOverflowS2));

wire enSigToM1;
assign enSigToM1 = countOverflowS1 & countOverflowS2; 

UnitCount #(.digitUpCount(9)) m1Count (
  .clk(clk),
  .loadIn(0),
  .loadCmd(loadCmd),
  .rst(rst), 
  .en(enSigToM1), 
  .unitTime(m1), 
  .counterOverflow(countOverflowM1));

wire enSigToM2;
assign enSigToM2 = enSigToM1 & countOverflowM1;

UnitCount #(.digitUpCount(5)) m2Count (
  .clk(clk), 
  .loadIn(0), 
  .loadCmd(loadCmd),
  .rst(rst), 
  .en(enSigToM2), 
  .unitTime(m2), 
  .counterOverflow(countOverflowM2));

wire enSigToH1;
assign enSigToH1 = enSigToM2 & countOverflowM2;
wire loadH1To1;
assign loadH1To1 = (countOverflowH2 & (h2==2) & 
  (enSigToH1==1)) | loadCmd;

UnitCount #(.digitUpCount(9)) h1Count (
  .clk(clk),
  .loadIn(1), // load 01:00:00 am
  .loadCmd(loadH1To1),
  .rst(rst),
  .en(enSigToH1),
  .unitTime(h1),
  .counterOverflow(countOverflowH1)
);

wire enSigToH2;
assign enSigToH2 = enSigToH1 & countOverflowH1;

UnitCount #(.digitUpCount(1)) h2Count (
  .clk(clk),
  .loadIn(0),
  .loadCmd(loadCmd),
  .rst(rst),
  .en(enSigToH2),
  .unitTime(h2),
  .counterOverflow(countOverflowH2)
);

endmodule

