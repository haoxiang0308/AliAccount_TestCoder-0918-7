// Definição de um enum para demonstrar o uso de match
#[derive(Debug)]
enum Status {
    Concluido,
    Pendente,
    EmAndamento,
    Erro(String),
}

// Função que usa match para lidar com diferentes valores do enum
fn tratar_status(status: Status) -> String {
    match status {
        Status::Concluido => "Tarefa concluída com sucesso!".to_string(),
        Status::Pendente => "Aguardando início da execução...".to_string(),
        Status::EmAndamento => "Tarefa em andamento, por favor aguarde.".to_string(),
        Status::Erro(mensagem) => format!("Ocorreu um erro: {}", mensagem),
    }
}

fn main() {
    // Exemplos de uso do enum e do match
    let status1 = Status::Concluido;
    let status2 = Status::Pendente;
    let status3 = Status::EmAndamento;
    let status4 = Status::Erro("Falha na conexão".to_string());

    println!("{}", tratar_status(status1));
    println!("{}", tratar_status(status2));
    println!("{}", tratar_status(status3));
    println!("{}", tratar_status(status4));

    // Demonstração de como o match pode ser usado em diferentes contextos
    let valor = 2;
    let descricao = match valor {
        1 => "um",
        2 => "dois", 
        3 => "três",
        _ => "outro valor",
    };
    
    println!("O valor {} é descrito como '{}'", valor, descricao);
}