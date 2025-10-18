// Testbench for Traffic Light Controller
module traffic_light_tb;

reg clk;
reg reset;
wire [2:0] NS_light;  // North-South light: [2]Red, [1]Yellow, [0]Green
wire [2:0] EW_light;  // East-West light: [2]Red, [1]Yellow, [0]Green

// Instantiate the traffic light controller
traffic_light_controller uut (
    .clk(clk),
    .reset(reset),
    .NS_light(NS_light),
    .EW_light(EW_light)
);

// Clock generation - 50 MHz clock (20ns period)
initial begin
    clk = 0;
    forever #10 clk = ~clk;  // Toggle every 10ns to create 20ns period
end

// Test sequence
initial begin
    // Initialize
    reset = 1;
    #50;
    reset = 0;
    
    // Run simulation for a sufficient time to see multiple cycles
    #1000000;  // Run for 1ms (50000 clock cycles at 50MHz)
    
    $display("Simulation completed.");
    $finish;
end

// Monitor the outputs
initial begin
    $monitor("Time: %0t ns | NS_light: %b (R=%b, Y=%b, G=%b) | EW_light: %b (R=%b, Y=%b, G=%b)", 
             $time, 
             NS_light, NS_light[2], NS_light[1], NS_light[0],
             EW_light, EW_light[2], EW_light[1], EW_light[0]);
end

// Write VCD file for waveform viewing
initial begin
    $dumpfile("traffic_light.vcd");
    $dumpvars(0, traffic_light_tb);
end

endmodule