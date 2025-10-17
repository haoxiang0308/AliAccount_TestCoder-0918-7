// Testbench for D-FlipFlop
module d_flipflop_tb;

// Inputs
reg clk;
reg reset;
reg d;

// Outputs
wire q;

// Instantiate the D-FlipFlop module
d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk; // 10 time unit clock period
end

// Test sequence
initial begin
    // Initialize
    reset = 1;
    d = 0;
    #10;
    
    // Release reset
    reset = 0;
    #10;
    
    // Test data input
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    // Test reset
    reset = 1;
    #10;
    
    reset = 0;
    #10;
    
    // More data tests
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    // End simulation
    $finish;
end

// Monitor signals
initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
end

endmodule