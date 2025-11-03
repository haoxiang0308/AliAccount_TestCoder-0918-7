-- Tabela Lua com métodos e metatable
local minha_tabela = {}
minha_tabela.valor = 0
minha_tabela.nome = "exemplo"

-- Métodos da tabela
function minha_tabela:definir_valor(novo_valor)
    self.valor = novo_valor
end

function minha_tabela:obter_valor()
    return self.valor
end

function minha_tabela:adicionar(valor)
    self.valor = self.valor + valor
end

function minha_tabela:subtrair(valor)
    self.valor = self.valor - valor
end

function minha_tabela:exibir()
    print("Nome: " .. self.nome)
    print("Valor: " .. self.valor)
end

-- Metatable com métodos especiais
local meta = {
    __add = function(t1, t2)
        local nova_tabela = {valor = t1.valor + t2.valor, nome = t1.nome .. "_" .. t2.nome}
        setmetatable(nova_tabela, getmetatable(t1))
        return nova_tabela
    end,
    
    __sub = function(t1, t2)
        local nova_tabela = {valor = t1.valor - t2.valor, nome = t1.nome}
        setmetatable(nova_tabela, getmetatable(t1))
        return nova_tabela
    end,
    
    __tostring = function(t)
        return "Tabela: " .. t.nome .. " com valor: " .. t.valor
    end,
    
    __index = function(t, k)
        print("Chave '" .. tostring(k) .. "' não encontrada")
        return nil
    end
}

-- Associar a metatable à tabela
setmetatable(minha_tabela, meta)

-- Exemplo de uso
print("Exemplo de uso da tabela com métodos e metatable:")
minha_tabela:definir_valor(10)
minha_tabela:exibir()

minha_tabela:adicionar(5)
print("Após adicionar 5: " .. minha_tabela:obter_valor())

minha_tabela:subtrair(3)
print("Após subtrair 3: " .. minha_tabela:obter_valor())

-- Testando operações com metatable
local outra_tabela = {}
outra_tabela.valor = 7
outra_tabela.nome = "outra"
setmetatable(outra_tabela, meta)

local soma = minha_tabela + outra_tabela
print("Resultado da soma: " .. tostring(soma))

local subtracao = minha_tabela - outra_tabela
print("Resultado da subtração: " .. tostring(subtracao))

-- Testando __tostring
print(minha_tabela)

-- Testando __index
print(minha_tabela.chave_inexistente)

return minha_tabela