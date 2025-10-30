import json
import random
import string
import os


def save_user_data(user_data, base_filename="user_data"):
    """
    Manipula um dicionário de dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_data (dict): Dicionário contendo os dados do usuário
        base_filename (str): Nome base para o arquivo (padrão: "user_data")
    
    Returns:
        str: Caminho completo do arquivo salvo
    """
    # Validação para garantir que user_data é um dicionário
    if not isinstance(user_data, dict):
        raise TypeError("user_data deve ser um dicionário")
    
    # Gera um nome de arquivo aleatório com base no nome base e sufixo aleatório
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    filename = f"{base_filename}_{random_suffix}.json"
    
    # Caminho completo do arquivo
    filepath = os.path.join(os.getcwd(), filename)
    
    # Salva o dicionário em formato JSON no arquivo
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    return filepath


def load_user_data(filepath):
    """
    Carrega dados de usuário de um arquivo JSON.
    
    Args:
        filepath (str): Caminho do arquivo a ser carregado
    
    Returns:
        dict: Dicionário contendo os dados do usuário
    """
    with open(filepath, 'r', encoding='utf-8') as file:
        return json.load(file)


def update_user_data(filepath, new_data):
    """
    Atualiza os dados de usuário em um arquivo existente.
    
    Args:
        filepath (str): Caminho do arquivo existente
        new_data (dict): Novos dados para atualizar no dicionário
    
    Returns:
        str: Caminho do arquivo atualizado
    """
    # Carrega os dados existentes
    try:
        with open(filepath, 'r', encoding='utf-8') as file:
            user_data = json.load(file)
    except FileNotFoundError:
        user_data = {}
    
    # Atualiza o dicionário com os novos dados
    user_data.update(new_data)
    
    # Salva os dados atualizados no mesmo arquivo
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    return filepath


# Exemplo de uso
if __name__ == "__main__":
    # Exemplo de dados de usuário
    user_info = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo"
    }
    
    # Salva os dados do usuário em um arquivo com nome aleatório
    saved_file = save_user_data(user_info)
    print(f"Dados do usuário salvos em: {saved_file}")
    
    # Carrega os dados novamente para verificar
    loaded_data = load_user_data(saved_file)
    print(f"Dados carregados: {loaded_data}")
    
    # Atualiza os dados do usuário
    updated_info = {
        "idade": 31,
        "profissao": "Desenvolvedor"
    }
    update_user_data(saved_file, updated_info)
    print("Dados atualizados com sucesso!")
    
    # Verifica os dados após atualização
    updated_data = load_user_data(saved_file)
    print(f"Dados após atualização: {updated_data}")