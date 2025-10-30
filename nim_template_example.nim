# Template em Nim para gerar código repetitivo
# Este exemplo mostra como usar templates e macros para gerar código

import macros

# Template simples para gerar funções de acesso a campos
template createGetterSetter*(T: typed, fieldName: untyped, fieldType: typedesc): untyped =
  proc `get fieldName`() : fieldType =
    result = T.fieldName

  proc `set fieldName`(value: fieldType) =
    T.fieldName = value

# Macro para gerar múltiplas funções de forma repetitiva
macro generateRepeatedCode(num: static[int]): untyped =
  result = newStmtList()
  for i in 1..num:
    let procName = ident("function" & $i)
    let body = newCall("echo", newStrLitNode("Esta é a função " & $i))
    result.add(newProc(name = procName, body = body))

# Exemplo de uso do template para criar uma estrutura com getters e setters
type
  Pessoa = object
    nome*: string
    idade*: int

# Usando o template para criar getters e setters para os campos
createGetterSetter(Pessoa, nome, string)
createGetterSetter(Pessoa, idade, int)

# Gerando funções repetitivas
generateRepeatedCode(5)

# Exemplo de uso
proc main() =
  var p: Pessoa
  p.nome = "João"
  p.idade = 30
  
  echo "Nome: ", p.nome
  echo "Idade: ", p.idade
  
  # Chamando as funções geradas
  function1()
  function2()
  function3()
  function4()
  function5()

main()