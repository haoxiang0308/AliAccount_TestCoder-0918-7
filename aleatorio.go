package main

import (
	"fmt"
)

func main() {
	// Crear un slice vacío
	var slice []int

	// Agregar elementos al slice
	slice = append(slice, 1)
	slice = append(slice, 2)
	slice = append(slice, 3)
	slice = append(slice, 4, 5, 6) // Agregar múltiples elementos

	// Imprimir el slice resultante
	fmt.Println("Slice resultante:", slice)
}