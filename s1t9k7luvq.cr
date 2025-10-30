# Macro para gerar métodos dinamicamente
macro define_methods(*names)
  {% for name in names %}
    def {{name.id}}
      puts "Método {{name.id}} foi chamado!"
    end
  {% end %} 
end

# Usando o macro para definir alguns métodos
define_methods(hello, world, crystal, programming)

# Classe para demonstrar o uso do macro
class ExampleClass
  define_methods(get_name, get_age, get_city)
end