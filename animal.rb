# Classe base
class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "O animal faz um som"
  end

  def apresentar
    "Olá, eu sou #{@nome}"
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

  def apresentar
    "#{super} e sou um cachorro da raça #{@raca}"
  end
end

# Exemplo de uso
animal_generico = Animal.new("Bicho")
cachorro = Cachorro.new("Rex", "Labrador")

puts animal_generico.fazer_som
puts animal_generico.apresentar

puts cachorro.fazer_som
puts cachorro.apresentar