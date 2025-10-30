# Exemplo de Template no Chef

Este exemplo demonstra como usar um template no Chef para gerar arquivos de configuração e salvá-los com um nome aleatório, como solicitado.

## Estrutura do Projeto

- `templates/config.erb`: Template ERB (formato usado no Chef) com variáveis e condicionais
- `simple_template_example.py`: Script Python que simula o uso do template para gerar arquivos de configuração
- `config_*.conf`: Arquivos de configuração gerados com nomes aleatórios

## Como Funciona

1. O template `config.erb` contém variáveis (como `<%= @server_name %>`) e condicionais (como `<% if @environment == 'production' %>`)
2. O script Python lê os dados de configuração e aplica ao template
3. Um nome de arquivo aleatório é gerado usando `generate_random_filename()`
4. O arquivo de configuração resultante é salvo com o nome aleatório

## No Chef Real

No Chef real, você usaria recursos como `template` assim:

```ruby
template "/path/to/config.conf" do
  source "config.erb"
  variables(
    server_name: "myapp.example.com",
    port: 3000,
    environment: "development"
  )
  action :create
end
```

## Resultado

O exemplo gerou com sucesso arquivos de configuração com base em um template e os salvou com nomes aleatórios, conforme solicitado.