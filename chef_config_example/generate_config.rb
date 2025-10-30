require 'erb'
require 'securerandom'

# Dados para o template
config_data = {
  environment: 'development',
  server_name: 'myapp.example.com',
  port: 3000,
  db_host: 'localhost',
  db_port: 5432,
  db_name: 'myapp_production',
  additional_params: {
    'max_connections' => 100,
    'timeout' => 30,
    'enable_ssl' => true
  }
}

# Ler o template
template_content = File.read('templates/config.erb')

# Criar o template ERB
template = ERB.new(template_content)

# Definir as variáveis para o template
binding_obj = binding
config_data.each { |key, value| eval("#{key} = #{value.inspect}", binding_obj) }

# Gerar o conteúdo do arquivo de configuração
generated_config = template.result(binding_obj)

# Gerar um nome de arquivo aleatório
random_filename = "config_#{SecureRandom.hex(8)}.txt"

# Salvar o arquivo gerado
File.write(random_filename, generated_config)

puts "Arquivo de configuração gerado com sucesso: #{random_filename}"
puts "Conteúdo do arquivo:"
puts generated_config