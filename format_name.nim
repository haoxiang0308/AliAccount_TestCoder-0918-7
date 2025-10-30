import strutils, random, times, os

# Inicializar generador de números aleatorios
randomize()

# Función para formatear un nombre completo
proc formatFullName(firstName, lastName: string): string =
  # Convertir a mayúscula la primera letra y minúsculas las demás
  result = capitalizeAscii(firstName) & " " & capitalizeAscii(lastName)

# Generar un nombre de archivo aleatorio
proc generateRandomFileName(extension: string): string =
  let timestamp = int(epochTime() * 1000) # milisegundos desde epoch
  let randomNum = rand(100000..999999) # número aleatorio de 6 dígitos
  result = "nombre_formateado_" & $timestamp & "_" & $randomNum & extension

# Nombre completo para formatear
let nombreCompleto = formatFullName("juan", "pérez")
echo "Nombre formateado: ", nombreCompleto

# Generar nombre de archivo aleatorio
let fileName = generateRandomFileName(".txt")
echo "Nombre del archivo: ", fileName

# Guardar el nombre formateado en el archivo
writeFile(fileName, nombreCompleto)
echo "Nombre guardado en el archivo: ", getCurrentDir() / fileName