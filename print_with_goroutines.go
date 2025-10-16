package main

import (
	"fmt"
	"time"
)

func printNumber(num int) {
	fmt.Println(num)
}

func main() {
	// 使用通道来同步goroutines
	done := make(chan bool)
	
	for i := 1; i <= 10; i++ {
		go func(n int) {
			printNumber(n)
			done <- true
		}(i)
	}
	
	// 等待所有goroutines完成
	for i := 1; i <= 10; i++ {
		<-done
	}
	
	// 短暂等待以确保所有输出都已完成
	time.Sleep(100 * time.Millisecond)
}