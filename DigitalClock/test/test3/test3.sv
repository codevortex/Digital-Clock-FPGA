reg [23:0] timeIn;
reg [23:0] timeBw;
reg [23:0] timeOut;

task test3();

  $display("Commencing Test 3");
  rst = 1;
  en = 1;
  loadCmd = 0;
  @ (negedge clk);
  @ (negedge clk);
  rst = 0;
  loadCmd = 1;
  @ (negedge clk);
  loadCmd = 0;
  
  for(int i = 0; i < 10; i=i+1) begin
    $display("Run %0d", i);
    
    repeat ($urandom_range(5000,1000)) @(negedge clk);
    $display("[%0d%0d]:[%0d%0d]:[%0d%0d]", h2, h1, m2, m1, s2, s1);
    @(negedge clk);
    en = 0;
    timeIn = {h2,h1,m2,m1,s2,s1};
    repeat($urandom_range(2500,1500)) @(negedge clk);
    timeBw = {h2,h1,m2,m1,s2,s1};
    repeat($urandom_range(2500,1500)) @(negedge clk);
    @(negedge clk);
    en = 1;
    timeOut = {h2,h1,m2,m1,s2,s1};

    if(timeIn != timeBw || timeBw != timeOut || timeIn != timeOut) begin
      $display("Test 3 Failed");
    end

    $display("[%0d%0d]:[%0d%0d]:[%0d%0d]\n", h2, h1, m2, m1, s2, s1);
    repeat ($urandom_range(5000,1000)) @(negedge clk);
  end
  $display("Test 3 Completed");
  $finish;
endtask;
