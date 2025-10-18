// Тестовая плата для D-триггера
`timescale 1ns / 1ps

module tb_d_flipflop;
    // Объявление сигналов
    reg clk;
    reg rst;
    reg d;
    wire q;

    // Инстанс модуля D-триггера (предполагаем, что модуль называется d_flipflop)
    d_flipflop uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10 нс
    end

    // Тестовые векторы
    initial begin
        // Инициализация сигналов
        rst = 1;
        d = 0;
        
        // Сброс
        #10;
        rst = 0;
        
        // Тестирование различных значений на входе D
        #10;
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        d = 1;  // Повтор значения
        #20;
        d = 0;
        #20;
        
        // Завершение симуляции
        #20;
        $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time=%0t ns, CLK=%b, RST=%b, D=%b, Q=%b", $time, clk, rst, d, q);
    end
endmodule