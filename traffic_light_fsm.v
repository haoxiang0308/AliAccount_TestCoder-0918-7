// Traffic Light Controller using Finite State Machine
// Controls a basic traffic light system with pedestrian crossing
module traffic_light_fsm (
    input wire clk,
    input wire reset,
    input wire pedestrian_request,  // Pedestrian button press
    output reg [2:0] ns_light,      // North-South light (Red=3'b100, Yellow=3'b010, Green=3'b001)
    output reg [2:0] ew_light       // East-West light (Red=3'b100, Yellow=3'b010, Green=3'b001)
);

// Define states for the FSM
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,      // North-South green, East-West red
          NS_YELLOW = 3'b010,     // North-South yellow, East-West red
          EW_GREEN = 3'b011,      // East-West green, North-South red
          EW_YELLOW = 3'b100,     // East-West yellow, North-South red
          PED_WAIT = 3'b101;      // Wait for pedestrian crossing

reg [2:0] current_state, next_state;

// Timer for controlling state duration
reg [21:0] timer;  // 22-bit timer for longer delays
parameter NS_GREEN_TIME = 22'd5000000,  // 5 seconds at 1MHz clock
          NS_YELLOW_TIME = 22'd2000000, // 2 seconds at 1MHz clock
          EW_GREEN_TIME = 22'd5000000,  // 5 seconds at 1MHz clock
          EW_YELLOW_TIME = 22'd2000000, // 2 seconds at 1MHz clock
          PED_WAIT_TIME = 22'd7000000;  // 7 seconds at 1MHz clock

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        timer <= 22'b0;
    end else begin
        if (current_state != next_state) begin
            current_state <= next_state;
            timer <= 22'b0;  // Reset timer when changing states
        end else begin
            timer <= timer + 1;  // Increment timer while in state
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: 
            next_state = NS_GREEN;
            
        NS_GREEN:
            if (timer >= NS_GREEN_TIME || pedestrian_request)
                next_state = NS_YELLOW;
            else
                next_state = NS_GREEN;
                
        NS_YELLOW:
            if (timer >= NS_YELLOW_TIME)
                next_state = EW_GREEN;
            else
                next_state = NS_YELLOW;
                
        EW_GREEN:
            if (timer >= EW_GREEN_TIME)
                next_state = EW_YELLOW;
            else
                next_state = EW_GREEN;
                
        EW_YELLOW:
            if (timer >= EW_YELLOW_TIME)
                next_state = NS_GREEN;  // Cycle back to NS direction
            else
                next_state = EW_YELLOW;
                
        default:
            next_state = IDLE;
    endcase
end

// Output logic - set light values based on current state
always @(posedge clk or posedge reset) begin
    if (reset) begin
        ns_light <= 3'b100;  // Red
        ew_light <= 3'b100;  // Red
    end else begin
        case (current_state)
            NS_GREEN: begin
                ns_light <= 3'b001;  // Green
                ew_light <= 3'b100;  // Red
            end
            NS_YELLOW: begin
                ns_light <= 3'b010;  // Yellow
                ew_light <= 3'b100;  // Red
            end
            EW_GREEN: begin
                ns_light <= 3'b100;  // Red
                ew_light <= 3'b001;  // Green
            end
            EW_YELLOW: begin
                ns_light <= 3'b100;  // Red
                ew_light <= 3'b010;  // Yellow
            end
            default: begin
                ns_light <= 3'b100;  // Red (safe state)
                ew_light <= 3'b100;  // Red (safe state)
            end
        endcase
    end
end

endmodule