def name = "Groovy"
def version = 4.0
def message = "Hola, $name $version!"
def randomNum = Math.abs(new Random().nextInt())

println message

// Guardar en archivo con nombre aleatorio
def fileName = "cadena_interpolada_${randomNum}.txt"
new File(fileName).write(message)

println "Cadena interpolada guardada en: $fileName"