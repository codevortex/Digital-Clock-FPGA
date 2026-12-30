task test1();
  $display("Commencing Test 1");
  rst = 1;
  en = 1;
  loadCmd = 0;
  @ (posedge clk);
  @ (posedge clk);
  #2 rst = 0;
  loadCmd = 1;
  @ (posedge clk);
  #2 loadCmd = 0;

  repeat (2000000) @ (negedge clk);
  $display("Test 1 Completed");
  $finish;
endtask;
