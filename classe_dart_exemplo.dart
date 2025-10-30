class Pessoa {
  String nome;
  int idade;
  String? email;

  // Construtor nomeado
  Pessoa.nomeado(this.nome, this.idade, {this.email});

  // Método para exibir informações
  void exibirInformacoes() {
    print('Nome: $nome, Idade: $idade, Email: $email');
  }
}

void main() {
  // Usando o construtor nomeado
  var pessoa1 = Pessoa.nomeado('João Silva', 30);
  var pessoa2 = Pessoa.nomeado('Maria Oliveira', 25, email: 'maria@example.com');
  
  pessoa1.exibirInformacoes();
  pessoa2.exibirInformacoes();
}