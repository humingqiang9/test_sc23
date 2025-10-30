# Função F# com Pipeline para Processamento de Dados

Este projeto contém uma função F# que demonstra o uso de pipeline para processar dados e salvá-los em um arquivo com nome aleatório.

## Descrição

O arquivo `PipelineProcessor.fs` contém:

- Uma função `processAndSaveData` que recebe uma lista de strings como entrada
- Utiliza operadores de pipeline (`|>`) para encadear operações de processamento:
  1. Converte todas as strings para maiúsculas
  2. Filtra strings vazias
  3. Adiciona um índice numérico a cada string
  4. Concatena todas as strings em um único texto com quebras de linha
- Gera um nome de arquivo aleatório usando `Guid.NewGuid()`
- Salva os dados processados em um arquivo de texto
- Retorna o caminho do arquivo salvo

## Código

O código principal está em `PipelineProcessor.fs` e inclui um exemplo de uso que processa uma lista de strings de exemplo.

## Como executar

Para compilar e executar este programa, você precisaria do .NET SDK instalado:

```bash
dotnet build
dotnet run
```

O programa irá processar os dados de exemplo e salvar o resultado em um arquivo com nome aleatório no diretório temporário do sistema.