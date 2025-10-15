package main

import (
	"fmt"
	"math/rand"
	"os"
	"strconv"
	"time"
)

func bubble(arr []int) []int {
	n := len(arr)
	for i := 0; i < n; i++ {
		for j := 0; j < n-i-1; j++ {
			if arr[j] > arr[j+1] {
				arr[j], arr[j+1] = arr[j+1], arr[j]
			}
		}
	}
	return arr
}

func main() {
	label := os.Args[1]
	n, _ := strconv.Atoi(os.Args[2])

	rand.Seed(time.Now().UnixNano())

	var sum float64
	for i := 0; i < 3; i++ {
		arr := make([]int, n)
		for k := 0; k < n; k++ {
			arr[k] = rand.Intn(n)
		}

		start := time.Now()
		bubble(arr)
		elapsed := time.Since(start)
		sum += elapsed.Seconds()
	}

	fmt.Printf("%.9f %s\n", sum/3.0, label)
}
