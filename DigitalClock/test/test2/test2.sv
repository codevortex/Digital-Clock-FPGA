task test2();
  $display("Commencing Test 2");
  rst = 1;
  en = 1;
  loadCmd = 0;
  @ (posedge clk);
  @ (posedge clk);
  #2 rst = 0;
  loadCmd = 1;
  @ (posedge clk);
  #2 loadCmd = 0;
  
  for(int i = 0; i < 10; i=i+1) begin
    $display("Run %0d", i);
    
    repeat ($urandom_range(1000,5000)) @ (negedge clk);
    $display("[%0d%0d]:[%0d%0d]:[%0d%0d]", h2, h1, m2, m1, s2, s1);
    @ (posedge clk);
    loadCmd = 1;
    @(posedge clk);
    loadCmd = 0;

    if({h2,h1,m2,m1,s2,s1} != 24'h010000) begin
      $display("Test 2 Failed");
    end

    $display("[%0d%0d]:[%0d%0d]:[%0d%0d]\n", h2, h1, m2, m1, s2, s1);
    repeat ($urandom_range(1000,5000)) @ (negedge clk);
  end
  $display("Test 2 Completed");
  $finish;
endtask;
