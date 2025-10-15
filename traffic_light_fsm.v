// 交通灯控制器 Verilog 状态机
// 控制红灯、黄灯、绿灯的循环切换

module traffic_light_controller (
    input wire clk,          // 系统时钟
    input wire reset,        // 复位信号
    input wire enable,       // 使能信号
    output reg [2:0] lights  // 三位输出：[2]红灯, [1]黄灯, [0]绿灯
);

// 定义状态
parameter RED    = 3'b001;   // 红灯亮
parameter YELLOW = 3'b010;   // 黄灯亮
parameter GREEN  = 3'b100;   // 绿灯亮

// 状态寄存器
reg [2:0] current_state, next_state;

// 状态转移逻辑
always @(posedge clk or posedge reset) begin
    if (reset)
        current_state <= RED;
    else
        current_state <= next_state;
end

// 下一状态逻辑
always @(*) begin
    case (current_state)
        RED:    next_state = enable ? GREEN : RED;
        GREEN:  next_state = YELLOW;
        YELLOW: next_state = RED;
        default: next_state = RED;
    endcase
end

// 输出逻辑 - 灯的状态
always @(*) begin
    case (current_state)
        RED:    lights = 3'b100;  // 红灯亮
        GREEN:  lights = 3'b001;  // 绿灯亮
        YELLOW: lights = 3'b010;  // 黄灯亮
        default: lights = 3'b100; // 默认红灯亮
    endcase
end

endmodule

// 测试模块
module tb_traffic_light;
    reg clk;
    reg reset;
    reg enable;
    wire [2:0] lights;
    
    // 实例化被测模块
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .lights(lights)
    );
    
    // 时钟生成
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10个时间单位的周期
    end
    
    // 测试序列
    initial begin
        // 初始化
        reset = 1;
        enable = 0;
        #10;
        reset = 0;
        enable = 1;
        
        // 运行一段时间观察状态转换
        #100;
        
        // 测试禁用功能
        enable = 0;
        #20;
        enable = 1;
        
        // 继续运行
        #100;
        
        $finish;
    end
    
    // 监控输出
    initial begin
        $monitor("Time: %0t | Reset: %b | Enable: %b | Lights [R Y G]: %b", 
                 $time, reset, enable, lights);
    end
    
endmodule