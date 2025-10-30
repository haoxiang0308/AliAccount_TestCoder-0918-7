package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan int, count int) {
	defer close(ch)
	for i := 1; i <= count; i++ {
		ch <- i
		time.Sleep(time.Millisecond * 100) // Simulate some work
	}
}

func consumer(ch chan int, resultCh chan string) {
	var data []int
	for value := range ch {
		data = append(data, value)
	}
	
	// Generate a random filename
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("output_%d.txt", rand.Intn(10000))
	
	// Write data to the file
	content := fmt.Sprintf("Data from channel: %v\n", data)
	err := os.WriteFile(filename, []byte(content), 0644)
	if err != nil {
		resultCh <- fmt.Sprintf("Error writing to file: %s", err)
		return
	}
	
	resultCh <- fmt.Sprintf("Data successfully written to %s", filename)
}

func main() {
	// Create channels
	ch := make(chan int)
	resultCh := make(chan string)
	
	// Start goroutines
	go producer(ch, 10)
	go consumer(ch, resultCh)
	
	// Wait for result
	result := <-resultCh
	fmt.Println(result)
}