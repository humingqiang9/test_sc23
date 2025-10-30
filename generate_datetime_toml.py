import tomli
import tomli_w
import datetime
import random
import string
import os

def generate_random_filename(extension=".toml", length=10):
    """Gera um nome de arquivo aleatório com a extensão especificada."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(length))
    return f"{random_name}{extension}"

def create_config_with_datetime():
    """Cria um arquivo TOML com um valor datetime para marcar o tempo de configuração."""
    # Obtém o datetime atual
    current_time = datetime.datetime.now(datetime.timezone.utc)
    
    # Cria um dicionário com o datetime
    config_data = {
        "configuration": {
            "timestamp": current_time
        }
    }
    
    # Gera um nome de arquivo aleatório
    filename = generate_random_filename()
    
    # Escreve o conteúdo no arquivo TOML
    with open(filename, "wb") as f:
        tomli_w.dump(config_data, f)
    
    print(f"Arquivo TOML criado: {filename}")
    print(f"Timestamp: {current_time}")
    
    return filename

if __name__ == "__main__":
    create_config_with_datetime()