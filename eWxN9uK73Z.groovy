// Closure para manipular coleções em Groovy
def manipularColecao = { colecao, operacao ->
    switch(operacao) {
        case "dobrar":
            return colecao.collect { it * 2 }
        case "filtrarPares":
            return colecao.findAll { it % 2 == 0 }
        case "soma":
            return colecao.sum()
        case "mapearQuadrado":
            return colecao.collect { it ** 2 }
        default:
            return colecao
    }
}

// Exemplo de uso dos closures
def numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println "Coleção original: ${numeros}"
println "Dobrar: ${manipularColecao(numeros, 'dobrar')}"
println "Filtrar pares: ${manipularColecao(numeros, 'filtrarPares')}"
println "Soma: ${manipularColecao(numeros, 'soma')}"
println "Mapear quadrado: ${manipularColecao(numeros, 'mapearQuadrado')}"

// Exemplo com closure anônima
def quadrado = { it ** 2 }
def resultado = [1, 2, 3, 4, 5].collect(quadrado)
println "Quadrados: ${resultado}"

// Exemplo com closure para filtragem
def maioresQueCinco = numeros.findAll { it > 5 }
println "Maiores que 5: ${maioresQueCinco}"
