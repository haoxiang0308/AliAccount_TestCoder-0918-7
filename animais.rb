# Classe base
class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "O animal faz um som"
  end

  def apresentar
    "Olá, sou #{@nome}"
  end
end

# Classe derivada que herda de Animal
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o construtor da classe pai
    @raca = raca
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "O cachorro late: Au au!"
  end

  # Novo método específico da classe Cachorro
  def mostrar_raca
    "Sou um #{@raca}"
  end
end

# Exemplo de uso
cachorro = Cachorro.new("Rex", "Labrador")
puts cachorro.apresentar
puts cachorro.fazer_som
puts cachorro.mostrar_raca