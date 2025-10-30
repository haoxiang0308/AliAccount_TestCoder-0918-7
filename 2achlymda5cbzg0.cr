# Macro em Crystal para gerar métodos dinamicamente
macro define_methods(*method_names)
  {% for method_name in method_names %}
    def {{method_name.id}}
      puts "Método {{method_name.id}} foi chamado!"
    end
  {% end %}
end

# Usando o macro para definir métodos
class ExampleClass
  define_methods(hello, world, crystal_macro)

  def other_method
    puts "Este é um método regular"
  end
end

# Testando os métodos gerados
obj = ExampleClass.new
obj.hello
obj.world
obj.crystal_macro
obj.other_method