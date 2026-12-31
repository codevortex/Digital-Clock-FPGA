`timescale 1ns/1ps
module DigitalClockTB();

  /* wires and reg declarations for testbench */
  wire [3:0] s1, s2, m1, m2, h1, h2;
  /* clock and rst generators */
  reg clk;
  reg rst;
  reg loadCmd;
  reg en;
  
  always #5 clk <= ~clk;

  /* instantiate design */
  DigitalClockTop dct (
    .clk(clk), 
    .rst(rst),
    .loadCmd(loadCmd),
    .en(en),
    .s1(s1),
    .s2(s2),
    .m1(m1),
    .m2(m2),
    .h1(h1),
    .h2(h2));

reg [3:0] tempS1;
reg [3:0] tempS2;

task checkSec (output secOverflow); 
begin
  reg [3:0] expectedS1 [10];
  reg [3:0] expectedS2 [6];

  reg [3:0] indexS1 = 4'b0;
  reg [3:0] indexS2 = 4'b0;

  for (reg[3:0] i = 0; i < 10; i=i+1)
  begin
    expectedS1[i] = i;
  end

  for (reg[3:0] j = 0; j < 6; j=j+1)
  begin
    expectedS2[j] = j;
  end

  while(1) begin
    @(posedge clk);
    if(rst) begin
      indexS1 = 0;
      indexS2 = 0;
      //@(posedge clk);
    end else begin
      tempS1 = indexS1;
      tempS2 = indexS2;
      if(loadCmd) begin
        indexS1 = 0;
        indexS2 = 0;
        //@(posedge clk);
      end else if(en) begin
        //#2;
        if(expectedS1[indexS1] !== s1) begin
          $display("Failed Sec @ time %t: Actual - %0d ; Expected - %0d\n",
            $time, expectedS1[indexS1], s1);
        end else begin
          //$display("Matched @ time %t\n", $time);
        end

        
        if(expectedS2[indexS2] !== s2) begin
          $display("Failed Sec @ time %t: Actual - %0d ; Expected - %0d\n",
            $time, expectedS2[indexS2], s2);
        end else begin
          //$display("Matched @ time %t\n", $time);
        end


        indexS1 = indexS1 + 1;
        //$display("Incrementing Index %t\n", $time);
        if(indexS1 > 9) begin 
          indexS1 = 0;
          indexS2 = indexS2 + 1;
          if(indexS2 > 5) begin
            indexS2 = 0;
          end
        end
        //@(posedge clk);
      end
    end
    //@(posedge clk);
  end


end
endtask;

reg minDebugM1;
reg minDebugM2;

wire enSigToM1;
assign enSigToM1 = ((s1 == 9) && (s2 == 5)) ? 1 : 0;

task checkMin (output minOverflow); 
  begin
    reg [3:0] expectedM1 [10];
    reg [3:0] expectedM2 [6];

    reg [3:0] indexM1 = 4'b0;
    reg [3:0] indexM2 = 4'b0;

    for (reg[3:0] i = 0; i < 10; i=i+1)
    begin
      expectedM1[i] = i;
    end

    for (reg[3:0] j = 0; j < 6; j=j+1)
    begin
      expectedM2[j] = j;
    end

    while(1) begin
      @(posedge clk);
      if(rst) begin
        indexM1 = 0;
        indexM2 = 0;
      end else begin
        if(loadCmd) begin
          indexM1 = 0;
          indexM2 = 0;
        end else if(en) begin
          //#2;
          if(expectedM1[indexM1] !== m1) begin
            $display("Failed Min @ time %t: Actual - %0d ; Expected - %0d\n",
              $time, m1, expectedM1[indexM1]);
            minDebugM1 = 1;
          end else begin
            //$display("Matched @ time %t\n", $time);
            minDebugM1 = 0;
          end

          
          if(expectedM2[indexM2] !== m2) begin
            $display("Failed Min @ time %t: Actual - %0d ; Expected - %0d\n",
              $time, m2, expectedM2[indexM2]);
              minDebugM2 = 1;
          end else begin
            //$display("Matched @ time %t\n", $time);
            minDebugM2 = 0;
          end

          if(enSigToM1 == 1) begin
            indexM1 = indexM1 + 1;
            //$display("Incrementing Index %t\n", $time);
            if(indexM1 > 9) begin 
              indexM1 = 0;
              indexM2 = indexM2 + 1;
              if(indexM2 > 5) begin
                indexM2 = 0;
              end
            end
          end
        end
      end
    end


  end
endtask;

wire enSigToH1;
assign enSigToH1 = ((enSigToM1 == 1) && 
  (m1==9) && (m2==5)) ? 1 : 0;

reg hDebugH1;
reg hDebugH2;

wire loadH;
assign loadH = ((h2==1) & (h1==2) &
 (enSigToH1 == 1)) | loadCmd;

task checkHours(hOverflow);
begin
    reg [3:0] expectedH1 [10];
    reg [3:0] expectedH2 [2];

    reg [3:0] indexH1 = 4'b1;
    reg indexH2 = 1'b0;

    for (reg[3:0] i = 0; i < 10; i=i+1)
    begin
      expectedH1[i] = i;
    end

    expectedH2[0] = 0;
    expectedH2[1] = 1;


    while(1) begin
      @(posedge clk);
      if(rst) begin
        indexH1 = 1;
        indexH2 = 0;
      end else begin
        if (loadH) begin
          indexH1 = 1;
          indexH2 = 0;
        end else if (en) begin
          if(expectedH1[indexH1] !== h1) begin
            $display("Failed Hr @ time %t: Actual - %0d ; Expected - %0d",
              $time, h1, expectedH1[indexH1]);
            hDebugH1 = 1;
          end else begin
            //$display("Matched @ time %t", $time);
            hDebugH1 = 0;
          end

          
          if(expectedH2[indexH2] !== h2) begin
            $display("Failed Hr @ time %t: Actual - %0d ; Expected - %0d",
              $time, h2, expectedH2[indexH2]);
              hDebugH2 = 1;
          end else begin
            //$display("Matched @ time %t", $time);
            hDebugH2 = 0;
          end

          if(enSigToH1==1) begin
            indexH1 = indexH1 + 1;
            if(indexH1 > 9) begin
              indexH1 = 0;
              indexH2 = indexH2 + 1;
            end
          end
        end
      end
    end

end
endtask;

int testCase;
`include "test/test1/test1.sv"
`include "test/test2/test2.sv"
`include "test/test3/test3.sv"

initial begin
  //Dump waves
  $dumpfile("DigitalClockVCD.vcd");
  $dumpvars(0,DigitalClockTB);

  void'($urandom(1));

  if($value$plusargs("TEST=%d", testCase)) begin
    $display("Running test #%0d", testCase);
  end

  case(testCase)
    1:begin
      test1();
    end
    2:begin
      test2();
    end
    3:begin
      test3();
    end
    default: begin
      $display("Unsupported test case");
      $finish;
    end
  endcase;
  $finish;
end

  wire secOverflow;
  wire minOverflow;
  wire hOverflow;
  initial begin
    @(posedge clk);
    fork
      checkSec(secOverflow);
      checkMin(minOverflow);
      checkHours(hOverflow);
    join_none
  end


endmodule
