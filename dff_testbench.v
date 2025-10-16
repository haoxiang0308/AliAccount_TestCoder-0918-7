// Testbench for D Flip-Flop
module dff_testbench;

  // Inputs
  reg clk;
  reg rst_n;  // Active low reset
  reg d;

  // Outputs
  wire q;
  wire q_bar;

  // Instantiate the D Flip-Flop module (assuming module name is d_flipflop)
  d_flipflop uut (
    .clk(clk),
    .rst_n(rst_n),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );

  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle every 5ns to get 10ns period
  end

  // Test sequence
  initial begin
    // Initialize signals
    d = 0;
    rst_n = 0;
    
    // Hold in reset for a bit
    #15;
    
    // Release reset
    rst_n = 1;
    #10;
    
    // Test different input values
    d = 0;
    #20;
    
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    d = 1;
    #20;
    
    // More test cases
    repeat(5) begin
      d = $random;
      #20;
    end
    
    // Finish simulation
    #20;
    $finish;
  end

  // Monitor outputs
  initial begin
    $monitor("Time: %0t | D: %b | Q: %b | Q_bar: %b | Reset: %b", $time, d, q, q_bar, rst_n);
  end

endmodule