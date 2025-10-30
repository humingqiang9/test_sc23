import random
import string
from datetime import datetime
import os

def generate_random_filename(prefix="config", extension="conf"):
    """Gera um nome de arquivo aleatório"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16))
    return f"{prefix}_{random_string}.{extension}"

# Dados para preencher o template
config_data = {
    'environment': 'development',
    'server_name': 'myapp.example.com',
    'port': 3000,
    'db_host': 'localhost',
    'db_port': 5432,
    'db_name': 'myapp_production',
    'additional_params': {
        'max_connections': 100,
        'timeout': 30,
        'enable_ssl': 'true'
    }
}

# Template mais simples que simula um template ERB do Chef
template = """
# Arquivo de configuração gerado automaticamente
# Criado em {timestamp}

server_name = {server_name}
port = {port}
debug = {debug}

# Configurações de banco de dados
database_host = {db_host}
database_port = {db_port}
database_name = {db_name}

# Parâmetros adicionais
{additional_params_str}
"""

# Determinar valor de debug com base no ambiente
debug_value = "false" if config_data['environment'] == 'production' else "true"

# Converter parâmetros adicionais para string
additional_params_str = "\n".join([f"{k} = {v}" for k, v in config_data['additional_params'].items()])

# Preencher o template com os dados
filled_template = template.format(
    timestamp=datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
    server_name=config_data['server_name'],
    port=config_data['port'],
    debug=debug_value,
    db_host=config_data['db_host'],
    db_port=config_data['db_port'],
    db_name=config_data['db_name'],
    additional_params_str=additional_params_str
)

# Gerar um nome de arquivo aleatório
random_filename = generate_random_filename()

# Salvar o arquivo gerado
with open(random_filename, 'w') as f:
    f.write(filled_template.strip())

print(f"Arquivo de configuração gerado com sucesso: {random_filename}")
print("Conteúdo do arquivo:")
print(filled_template.strip())

# Listar arquivos no diretório para confirmar a criação
print("\nArquivos no diretório:")
for file in os.listdir('.'):
    if file.startswith('config_'):
        print(f"- {file}")