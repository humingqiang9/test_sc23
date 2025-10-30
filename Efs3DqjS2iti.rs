// Definindo um enum de exemplo
enum Status {
    Ativo,
    Inativo,
    Pendente,
    Bloqueado,
}

// Função que usa match para lidar com diferentes valores do enum
fn descrever_status(status: Status) -> String {
    match status {
        Status::Ativo => "O usuário está ativo".to_string(),
        Status::Inativo => "O usuário está inativo".to_string(),
        Status::Pendente => "O usuário está pendente".to_string(),
        Status::Bloqueado => "O usuário está bloqueado".to_string(),
    }
}

// Função que demonstra match com valores que contêm dados
enum Mensagem {
    Sair,
    Mover { x: i32, y: i32 },
    Escrever(String),
    MudarCor(i32, i32, i32),
}

fn processar_mensagem(msg: Mensagem) -> String {
    match msg {
        Mensagem::Sair => "Encerrando o programa".to_string(),
        Mensagem::Mover { x, y } => format!("Movendo para posição ({}, {})", x, y),
        Mensagem::Escrever(texto) => format!("Escrevendo: {}", texto),
        Mensagem::MudarCor(r, g, b) => format!("Mudando cor para RGB({}, {}, {})", r, g, b),
    }
}

fn main() {
    // Testando o primeiro enum
    let status_atual = Status::Ativo;
    println!("{}", descrever_status(status_atual));
    
    let status_atual2 = Status::Bloqueado;
    println!("{}", descrever_status(status_atual2));
    
    // Testando o segundo enum com dados
    let mensagem1 = Mensagem::Escrever("Olá, Rust!".to_string());
    let mensagem2 = Mensagem::Mover { x: 10, y: 20 };
    let mensagem3 = Mensagem::MudarCor(255, 0, 0);
    let mensagem4 = Mensagem::Sair;
    
    println!("{}", processar_mensagem(mensagem1));
    println!("{}", processar_mensagem(mensagem2));
    println!("{}", processar_mensagem(mensagem3));
    println!("{}", processar_mensagem(mensagem4));
    
    // Demonstrando como o match exaustivo obriga a cobrir todos os casos
    println!("Exemplo completo de uso de match com enums em Rust!");
}