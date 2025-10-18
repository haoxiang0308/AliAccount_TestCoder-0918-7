// Тестовая плата для модуля D-триггера
`timescale 1ns / 1ps

module tb_d_flipflop;
    
    // Объявление сигналов
    reg clk;
    reg rst;
    reg d;
    wire q;
    
    // Инстанцирование тестируемого модуля
    d_flipflop uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );
    
    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Тактовый период 10 нс
    end
    
    // Инициализация теста
    initial begin
        // Инициализация сигналов
        rst = 1;
        d = 0;
        
        // Ждем немного и сбрасываем
        #10;
        rst = 0;
        
        // Тестирование различных входных комбинаций
        #10;
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        d = 1;
        #20;
        d = 0;
        #20;
        
        // Завершение симуляции
        $display("Тест завершен");
        $finish;
    end
    
    // Мониторинг сигналов
    initial begin
        $monitor("Время=%0t, CLK=%b, RST=%b, D=%b, Q=%b", $time, clk, rst, d, q);
    end
    
endmodule