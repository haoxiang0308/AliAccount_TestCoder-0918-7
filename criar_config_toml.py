import toml
import datetime
import random
import string

# Gerar um nome de arquivo aleatório
def gerar_nome_arquivo_aleatorio(extensao='.toml', tamanho=10):
    caracteres = string.ascii_letters + string.digits
    nome_aleatorio = ''.join(random.choice(caracteres) for _ in range(tamanho))
    return f"{nome_aleatorio}{extensao}"

# Criar um dicionário com dados de configuração contendo datetime
dados_config = {
    "configuracao": {
        "timestamp": datetime.datetime.now().isoformat()
    }
}

# Gerar nome de arquivo aleatório
nome_arquivo = gerar_nome_arquivo_aleatorio()

# Salvar dados no arquivo TOML
with open(nome_arquivo, 'w', encoding='utf-8') as arquivo:
    toml.dump(dados_config, arquivo)

print(f"Arquivo TOML criado: {nome_arquivo}")
print(f"Conteúdo do arquivo:\n{toml.dumps(dados_config)}")