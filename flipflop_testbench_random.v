// Testbench for D Flip-Flop
module tb_d_flipflop;

    // Testbench signals
    reg clk;
    reg reset;
    reg d;
    wire q;

    // Instantiate the D flip-flop
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        reset = 0;
        
        // Test different input combinations
        #10 d = 1;
        #20 d = 0;
        #20 d = 1;
        #20 d = 0;
        
        // Test reset again
        #10 reset = 1;
        #10 reset = 0;
        #20 d = 1;
        
        // Finish simulation
        #30 $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
    end

endmodule