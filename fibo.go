package main

import (
	"fmt"
	"os"
	"strconv"
	"time"
)

func fibo(n int) int {
	if n <= 1 {
		return n
	}
	return fibo(n-1) + fibo(n-2)
}

func main() {
	label := os.Args[1]
	n, _ := strconv.Atoi(os.Args[2])

	var sum float64
	for i := 0; i < 3; i++ {
		start := time.Now()
		fibo(n)
		elapsed := time.Since(start)
		sum += elapsed.Seconds()
	}

	fmt.Printf("%.9f %s\n", sum/3.0, label)
}
