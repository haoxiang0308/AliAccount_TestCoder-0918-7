# Classe base (Pai)
class Animal
  def initialize(nome)
    @nome = nome
  end

  def comer
    "#{@nome} está comendo."
  end

  def fazer_som
    "#{@nome} faz um som."
  end
end

# Classe filha que herda de Animal
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o construtor da classe pai
    @raca = raca
  end

  # Sobrescrita do método comer
  def comer
    "#{@nome} está comendo ração."
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "#{@nome} late: Au au!"
  end

  # Novo método específico da classe filha
  def correr
    "#{@nome} está correndo."
  end
end

# Outra classe filha que herda de Animal
class Gato < Animal
  def initialize(nome, cor)
    super(nome)
    @cor = cor
  end

  def comer
    "#{@nome} está comendo ração para gatos."
  end

  def fazer_som
    "#{@nome} mia: Miau!"
  end

  def arranhar
    "#{@nome} está arranhando."
  end
end

# Exemplo de uso
cachorro = Cachorro.new("Rex", "Labrador")
puts cachorro.comer
puts cachorro.fazer_som
puts cachorro.correr

puts "---"

gato = Gato.new("Mimi", "Branco")
puts gato.comer
puts gato.fazer_som
puts gato.arranhar
