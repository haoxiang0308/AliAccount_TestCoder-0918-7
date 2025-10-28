// Testbench for D Flip-Flop
module test_d_flipflop;

// Testbench signals
reg clk;
reg reset;
reg d;
wire q;
wire q_bar;

// Instantiate the D Flip-Flop module
d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clock every 5 time units
end

// Test sequence
initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    $display("Time: %0t, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Release reset
    reset = 0;
    #10;
    $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Test with D = 0
    d = 0;
    #10;
    $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Test with D = 1
    d = 1;
    #10;
    $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Test with D = 0 again
    d = 0;
    #10;
    $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Test with D = 1 again
    d = 1;
    #10;
    $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Finish simulation
    #20;
    $finish;
end

endmodule