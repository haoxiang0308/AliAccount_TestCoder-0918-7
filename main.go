package main

import (
	"fmt"
	"math/rand"
	"time"
)

func main() {
	// Inicializar el generador de números aleatorios
	rand.Seed(time.Now().UnixNano())

	// Crear un slice vacío de enteros
	var numeros []int

	// Agregar elementos al slice
	numeros = append(numeros, 10)
	numeros = append(numeros, 20)
	numeros = append(numeros, 30)
	numeros = append(numeros, 40)
	numeros = append(numeros, 50)

	// Imprimir el slice resultante
	fmt.Println("Slice resultante:", numeros)

	// Generar un nombre de archivo aleatorio (8 caracteres alfanuméricos)
	nombreArchivo := generarNombreAleatorio(8) + ".txt"

	// Guardar los datos en el archivo
	err := guardarEnArchivo(nombreArchivo, numeros)
	if err != nil {
		fmt.Printf("Error al guardar el archivo: %v\n", err)
		return
	}

	fmt.Printf("Datos guardados en el archivo: %s\n", nombreArchivo)
}

// Función para generar un nombre aleatorio
func generarNombreAleatorio(longitud int) string {
	const letras = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
	resultado := make([]byte, longitud)
	for i := range resultado {
		resultado[i] = letras[rand.Intn(len(letras))]
	}
	return string(resultado)
}

// Función para guardar los datos en un archivo
func guardarEnArchivo(nombre string, datos []int) error {
	file, err := rand.CreateFile(nombre)
	if err != nil {
		return err
	}
	defer file.Close()

	for _, num := range datos {
		_, err := fmt.Fprintf(file, "%d\n", num)
		if err != nil {
			return err
		}
	}

	return nil
}