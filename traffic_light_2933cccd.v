// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with Red, Yellow, Green lights
// for both North-South and East-West directions

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] ns_light, // North-South light (Red, Yellow, Green)
    output reg [2:0] ew_light  // East-West light (Red, Yellow, Green)
);

    // Light control bits: [2] = Red, [1] = Yellow, [0] = Green
    parameter RED = 3'b100;
    parameter YELLOW = 3'b010;
    parameter GREEN = 3'b001;
    parameter OFF = 3'b000;

    // Define states for the FSM
    parameter NS_GREEN = 3'b000;    // North-South Green, East-West Red
    parameter NS_YELLOW = 3'b001;   // North-South Yellow, East-West Red
    parameter EW_GREEN = 3'b010;    // North-South Red, East-West Green
    parameter EW_YELLOW = 3'b011;   // North-South Red, East-West Yellow
    parameter ALL_RED = 3'b100;     // All lights Red (safety state)

    reg [2:0] current_state, next_state;

    // Clock divider to slow down the state transitions
    reg [23:0] counter;  // 24-bit counter for timing
    parameter COUNT_MAX = 24'd25000000; // For 25MHz clock, this gives ~1 second intervals

    // Counter to control state timing
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            counter <= 24'b0;
        end else begin
            if (counter < COUNT_MAX) begin
                counter <= counter + 1;
            end else begin
                counter <= 24'b0;
            end
        end
    end

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
        end else if (counter == COUNT_MAX) begin  // Change state every second
            current_state <= next_state;
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                if (counter == COUNT_MAX) 
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            NS_YELLOW: begin
                if (counter == COUNT_MAX) 
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            EW_GREEN: begin
                if (counter == COUNT_MAX) 
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            EW_YELLOW: begin
                if (counter == COUNT_MAX) 
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            end
            default: next_state = NS_GREEN;  // Default to NS_GREEN
        endcase
    end

    // Output logic - determine light states based on current state
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                ns_light = GREEN;
                ew_light = RED;
            end
            NS_YELLOW: begin
                ns_light = YELLOW;
                ew_light = RED;
            end
            EW_GREEN: begin
                ns_light = RED;
                ew_light = GREEN;
            end
            EW_YELLOW: begin
                ns_light = RED;
                ew_light = YELLOW;
            end
            default: begin
                ns_light = RED;
                ew_light = RED;
            end
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;

    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period (100MHz)
    end

    // Test sequence
    initial begin
        $display("Time, NS_Light, EW_Light");
        $monitor("%0t, NS=%b, EW=%b", $time, ns_light, ew_light);
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for several cycles
        #5000;
        
        $finish;
    end

endmodule