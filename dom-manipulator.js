// Script para manipular o DOM e salvar em arquivo com nome aleatório

// Função para alterar o texto de um elemento
function alterarTextoElemento(seletor, novoTexto) {
    const elemento = document.querySelector(seletor);
    if (elemento) {
        elemento.textContent = novoTexto;
        return true;
    } else {
        console.error(`Elemento com seletor "${seletor}" não encontrado.`);
        return false;
    }
}

// Função para gerar um nome de arquivo aleatório
function gerarNomeArquivoAleatorio(extensao = '.txt') {
    const caracteres = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let nomeArquivo = 'arquivo_';
    for (let i = 0; i < 10; i++) {
        nomeArquivo += caracteres.charAt(Math.floor(Math.random() * caracteres.length));
    }
    return nomeArquivo + extensao;
}

// Função para salvar conteúdo em arquivo
function salvarEmArquivo(conteudo, nomeArquivo) {
    const blob = new Blob([conteudo], { type: 'text/plain' });
    const url = URL.createObjectURL(blob);
    
    const a = document.createElement('a');
    a.href = url;
    a.download = nomeArquivo;
    
    document.body.appendChild(a);
    a.click();
    
    // Limpar após o download
    setTimeout(() => {
        document.body.removeChild(a);
        window.URL.revokeObjectURL(url);
    }, 100);
}

// Função principal que combina todas as operações
function manipularDOMSalvarArquivo(seletor, novoTexto) {
    // Primeiro, altera o texto do elemento
    const sucesso = alterarTextoElemento(seletor, novoTexto);
    
    if (sucesso) {
        // Gera um nome de arquivo aleatório
        const nomeArquivo = gerarNomeArquivoAleatorio('.txt');
        
        // Cria o conteúdo a ser salvo
        const conteudo = `Texto alterado no elemento "${seletor}":\n${novoTexto}\n\nData: ${new Date().toLocaleString()}`;
        
        // Salva o conteúdo em arquivo
        salvarEmArquivo(conteudo, nomeArquivo);
        
        console.log(`Texto alterado com sucesso e salvo em "${nomeArquivo}"`);
        return nomeArquivo;
    } else {
        console.error('Falha ao alterar o texto do elemento.');
        return null;
    }
}

// Exemplo de uso:
// manipularDOMSalvarArquivo('#meu-elemento', 'Novo texto definido pelo script');

// Tornando as funções disponíveis globalmente
window.alterarTextoElemento = alterarTextoElemento;
window.gerarNomeArquivoAleatorio = gerarNomeArquivoAleatorio;
window.salvarEmArquivo = salvarEmArquivo;
window.manipularDOMSalvarArquivo = manipularDOMSalvarArquivo;