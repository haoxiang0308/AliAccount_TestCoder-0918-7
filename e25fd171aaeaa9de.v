// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input clk,
    input reset,
    output reg [2:0] NS_light,  // North-South light: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] EW_light   // East-West light: [2]Red, [1]Yellow, [0]Green
);

// Define states for the traffic light controller
parameter GREEN_NS = 3'b000,     // North-South Green, East-West Red
          YELLOW_NS = 3'b001,    // North-South Yellow, East-West Red
          GREEN_EW = 3'b010,     // North-South Red, East-West Green
          YELLOW_EW = 3'b011;    // North-South Red, East-West Yellow

reg [2:0] current_state, next_state;

// Counter for timing control
reg [21:0] timer;  // 22-bit counter for longer timing periods
parameter NS_GREEN_TIME = 22'h100000,  // Time for North-South Green
          NS_YELLOW_TIME = 22'h020000, // Time for North-South Yellow
          EW_GREEN_TIME = 22'h100000,  // Time for East-West Green
          EW_YELLOW_TIME = 22'h020000; // Time for East-West Yellow

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= GREEN_NS;
        timer <= 22'b0;
    end
    else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            timer <= 22'b0;  // Reset timer when state changes
        end
        else begin
            timer <= timer + 1;  // Increment timer
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        GREEN_NS: begin
            if (timer >= NS_GREEN_TIME)
                next_state = YELLOW_NS;
            else
                next_state = GREEN_NS;
        end
        YELLOW_NS: begin
            if (timer >= NS_YELLOW_TIME)
                next_state = GREEN_EW;
            else
                next_state = YELLOW_NS;
        end
        GREEN_EW: begin
            if (timer >= EW_GREEN_TIME)
                next_state = YELLOW_EW;
            else
                next_state = GREEN_EW;
        end
        YELLOW_EW: begin
            if (timer >= EW_YELLOW_TIME)
                next_state = GREEN_NS;
            else
                next_state = YELLOW_EW;
        end
        default: next_state = GREEN_NS;
    endcase
end

// Output logic - set the traffic light colors based on current state
always @(*) begin
    case (current_state)
        GREEN_NS: begin
            NS_light = 3'b001;  // Green for North-South
            EW_light = 3'b100;  // Red for East-West
        end
        YELLOW_NS: begin
            NS_light = 3'b010;  // Yellow for North-South
            EW_light = 3'b100;  // Red for East-West
        end
        GREEN_EW: begin
            NS_light = 3'b100;  // Red for North-South
            EW_light = 3'b001;  // Green for East-West
        end
        YELLOW_EW: begin
            NS_light = 3'b100;  // Red for North-South
            EW_light = 3'b010;  // Yellow for East-West
        end
        default: begin
            NS_light = 3'b100;  // Default to Red for North-South
            EW_light = 3'b100;  // Default to Red for East-West
        end
    endcase
end

endmodule