// Testbench for D-Flip-Flop
`timescale 1ns/1ps

module d_flipflop_tb;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D-Flip-Flop module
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
        forever #5 clk = ~clk;  // 10ns period
    end

    // Test sequence
    initial begin
        // Initialize
        $display("Starting D-Flip-Flop testbench");
        $monitor("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
        
        // Initialize signals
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
        
        $display("Testbench completed");
        $finish;
    end

endmodule