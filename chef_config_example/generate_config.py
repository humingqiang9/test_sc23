import random
import string
from datetime import datetime
import os

def generate_random_filename(extension="txt"):
    """Gera um nome de arquivo aleatório"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16))
    return f"config_{random_string}.{extension}"

def render_template(template_content, **kwargs):
    """Renderiza um template substituindo variáveis"""
    # Substitui variáveis no template
    rendered = template_content
    
    # Lida com condicionais simples primeiro
    if kwargs.get('environment') == 'production':
        # Substitui o bloco if-else para production
        start_if = rendered.find("<% if @environment == 'production' %>")
        end_else = rendered.find("<% else %>")
        end_if = rendered.find("<% end %>")
        
        if start_if != -1 and end_else != -1 and end_if != -1:
            before_if = rendered[:start_if]
            content_if = rendered[start_if + 35:end_else]  # 35 é o comprimento do início do if
            after_if = rendered[end_if + 7:]               # 7 é o comprimento do end
            
            final_content = before_if + content_if + after_if
            rendered = final_content
    else:
        # Substitui o bloco if-else para não production (usa o else)
        start_if = rendered.find("<% if @environment == 'production' %>")
        end_else = rendered.find("<% else %>")
        end_if = rendered.find("<% end %>")
        
        if start_if != -1 and end_else != -1 and end_if != -1:
            before_if = rendered[:start_if]
            content_else = rendered[end_else + 9:end_if]
            after_if = rendered[end_if + 7:]
            
            final_content = before_if + content_else + after_if
            rendered = final_content
    
    # Substitui variáveis simples
    for key, value in kwargs.items():
        if isinstance(value, dict):
            # Para dicionários, vamos gerar entradas
            dict_entries = []
            for k, v in value.items():
                dict_entries.append(f"{k} = {v}")
            dict_content = "\n".join(dict_entries)
            rendered = rendered.replace(f"<%= @additional_params.each do |key, value| %>\n<%= key %> = <%= value %>\n<% end %>", dict_content)
        else:
            rendered = rendered.replace(f"<%= @{key} %>", str(value))
    
    # Substitui a data/hora
    rendered = rendered.replace("<%= Time.now %>", datetime.now().strftime("%Y-%m-%d %H:%M:%S"))
    
    # Remove linhas vazias extras de blocos ERB
    rendered = "\n".join([line for line in rendered.splitlines() if not line.strip().startswith("<%") and not line.strip().endswith("%>")])
    
    return rendered

# Conteúdo do template (como seria em um cookbook do Chef)
template_content = """# Arquivo de configuração gerado automaticamente
# Criado em <%= Time.now %>

<% if @environment == 'production' %>
server_name = <%= @server_name %>
port = <%= @port %>
debug = false
<% else %>
server_name = <%= @server_name %>
port = <%= @port %>
debug = true
<% end %>

# Configurações de banco de dados
database_host = <%= @db_host %>
database_port = <%= @db_port %>
database_name = <%= @db_name %>

# Parâmetros adicionais
<% @additional_params.each do |key, value| %>
<%= key %> = <%= value %>
<% end %>
"""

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

# Renderiza o template com os dados
generated_config = render_template(template_content, **config_data)

# Gera um nome de arquivo aleatório
random_filename = generate_random_filename("conf")

# Salva o arquivo gerado
with open(random_filename, 'w') as f:
    f.write(generated_config)

print(f"Arquivo de configuração gerado com sucesso: {random_filename}")
print("Conteúdo do arquivo:")
print(generated_config)

# Lista arquivos no diretório para confirmar a criação
print("\nArquivos no diretório:")
for file in os.listdir('.'):
    if file.startswith('config_'):
        print(f"- {file}")