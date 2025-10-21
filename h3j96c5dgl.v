// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  
  // D Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instantiate the D Flip-Flop module
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5 time units to get 10ns period
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles with reset active
    #20;
    
    // Deassert reset
    reset = 0;
    #10;
    
    // Test different input combinations
    d = 1; 
    #20;
    
    d = 0;
    #20;
    
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    // Test with reset
    reset = 1;
    #15;
    
    reset = 0;
    d = 1;
    #20;
    
    // Finish simulation
    $finish;
  end
  
  // Monitor output signals
  initial begin
    $monitor("Time: %0t | CLK: %b RESET: %b D: %b Q: %b Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end
  
  // Write output to file
  initial begin
    $dumpfile("dff_testbench.vcd");
    $dumpvars(0, dff_testbench);
  end

endmodule