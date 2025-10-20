// Testbench for D Flip-Flop
module d_flipflop_testbench;
  
  // Declare signals
  reg clk;
  reg reset;
  reg d;
  wire q, q_not;
  
  // Instantiate the D flip-flop (assuming module name is d_flipflop)
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_not(q_not)
  );
  
  // Clock generation - 10 time units period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5 time units (period of 10)
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input values
    #10;
    d = 1;  // Set D to 1
    #10;
    d = 0;  // Set D to 0
    #10;
    d = 1;  // Set D to 1
    #10;
    d = 0;  // Set D to 0
    
    // Test reset functionality
    #10;
    reset = 1;  // Should reset output
    #10;
    reset = 0;
    d = 1;
    #10;
    
    // Finish simulation
    $display("Simulation completed");
    $finish;
  end
  
  // Monitor signals
  initial begin
    $monitor("Time=%0t, CLK=%b, RESET=%b, D=%b, Q=%b, Q_NOT=%b", 
             $time, clk, reset, d, q, q_not);
  end

endmodule