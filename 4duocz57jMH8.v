// Testbench for D-Flip-Flop
`timescale 1ns/1ps

module d_flipflop_tb;

    reg clk;
    reg reset;
    reg d;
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

    // Generate clock signal
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns period
    end

    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        $display("Time: %0t - Reset applied, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        // Release reset and test different inputs
        reset = 0;
        #10;
        $display("Time: %0t - After reset release, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        // Test input d = 1
        d = 1;
        #10;
        $display("Time: %0t - D = 1, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        // Change input d = 0
        d = 0;
        #10;
        $display("Time: %0t - D = 0, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        // Change input d = 1 again
        d = 1;
        #10;
        $display("Time: %0t - D = 1, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        // Apply reset again
        reset = 1;
        #10;
        $display("Time: %0t - Reset applied again, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        // Release reset
        reset = 0;
        #10;
        $display("Time: %0t - Final state, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        // End simulation
        $finish;
    end

endmodule