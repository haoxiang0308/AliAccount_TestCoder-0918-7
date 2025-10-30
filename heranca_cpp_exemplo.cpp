#include <iostream>
#include <string>

// Classe base
class Veiculo {
protected:
    std::string marca;
    int ano;

public:
    // Construtor da classe base
    Veiculo(std::string m, int a) : marca(m), ano(a) {}

    // Método virtual para demonstrar polimorfismo
    virtual void exibirInfo() {
        std::cout << "Veículo - Marca: " << marca << ", Ano: " << ano << std::endl;
    }

    // Método para obter a marca
    std::string getMarca() const {
        return marca;
    }

    // Método para obter o ano
    int getAno() const {
        return ano;
    }
};

// Classe derivada
class Carro : public Veiculo {
private:
    int numeroPortas;

public:
    // Construtor da classe derivada
    Carro(std::string m, int a, int np) : Veiculo(m, a), numeroPortas(np) {}

    // Sobrescrita do método da classe base
    void exibirInfo() override {
        std::cout << "Carro - Marca: " << marca << ", Ano: " << ano 
                  << ", Número de portas: " << numeroPortas << std::endl;
    }

    // Método específico da classe derivada
    int getNumeroPortas() const {
        return numeroPortas;
    }
};

int main() {
    // Criando objetos das classes
    Veiculo veiculoBase("Generico", 2020);
    Carro carro1("Fiat", 2022, 4);

    // Exibindo informações
    veiculoBase.exibirInfo();
    carro1.exibirInfo();

    // Demonstrando acesso a métodos da classe base através da classe derivada
    std::cout << "Marca do carro: " << carro1.getMarca() << std::endl;
    std::cout << "Ano do carro: " << carro1.getAno() << std::endl;
    std::cout << "Número de portas do carro: " << carro1.getNumeroPortas() << std::endl;

    return 0;
}