import xml.etree.ElementTree as ET
import random
import string
import os

def add_metadata_attributes(xml_content, metadata_dict):
    """
    Adiciona atributos de metadados a todos os elementos XML
    
    Args:
        xml_content (str): Conteúdo XML como string
        metadata_dict (dict): Dicionário com pares chave-valor para adicionar como atributos
    
    Returns:
        Element: Elemento XML raiz com os atributos adicionados
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Função recursiva para adicionar atributos a todos os elementos
    def add_attributes_recursive(element):
        # Adiciona os atributos de metadados ao elemento atual
        for key, value in metadata_dict.items():
            element.set(key, str(value))
        
        # Recursivamente adiciona atributos a todos os filhos
        for child in element:
            add_attributes_recursive(child)
    
    add_attributes_recursive(root)
    return root

def generate_random_filename(extension="xml"):
    """
    Gera um nome de arquivo aleatório
    
    Args:
        extension (str): Extensão do arquivo (padrão: xml)
    
    Returns:
        str: Nome de arquivo aleatório
    """
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.{extension}"

def save_xml_to_file(element, directory="/workspace", filename=None):
    """
    Salva o elemento XML em um arquivo
    
    Args:
        element (Element): Elemento XML a ser salvo
        directory (str): Diretório onde salvar o arquivo
        filename (str): Nome do arquivo (se None, gera nome aleatório)
    
    Returns:
        str: Caminho completo do arquivo salvo
    """
    if filename is None:
        filename = generate_random_filename()
    
    filepath = os.path.join(directory, filename)
    tree = ET.ElementTree(element)
    tree.write(filepath, encoding="utf-8", xml_declaration=True)
    return filepath

def main():
    """
    Função principal que permite ao usuário especificar XML e metadados
    """
    import argparse
    
    parser = argparse.ArgumentParser(description="Adiciona atributos de metadados a elementos XML e salva em arquivo com nome aleatório")
    parser.add_argument("--xml_file", type=str, help="Caminho para o arquivo XML de entrada")
    parser.add_argument("--output_dir", type=str, default="/workspace", help="Diretório para salvar o arquivo de saída")
    parser.add_argument("--metadata", type=str, nargs='+', help="Metadados no formato chave=valor (ex: --metadata created_by=meu_nome version=1.0)")
    
    args = parser.parse_args()
    
    # Se não for fornecido um arquivo XML, usa o XML de exemplo
    if args.xml_file:
        with open(args.xml_file, 'r', encoding='utf-8') as f:
            xml_content = f.read()
    else:
        # XML de exemplo
        xml_content = """<?xml version="1.0" encoding="UTF-8"?>
<root>
    <person id="1">
        <name>João</name>
        <age>30</age>
        <city>São Paulo</city>
    </person>
    <person id="2">
        <name>Maria</name>
        <age>25</age>
        <city>Rio de Janeiro</city>
    </person>
</root>"""
    
    # Se não forem fornecidos metadados, usa os padrões
    if args.metadata:
        metadata = {}
        for item in args.metadata:
            if '=' in item:
                key, value = item.split('=', 1)
                metadata[key] = value
            else:
                print(f"Aviso: '{item}' não está no formato chave=valor e será ignorado")
    else:
        # Dicionário com metadados padrão
        metadata = {
            "created_by": "xml_metadata_adder",
            "created_date": "2025-11-04",
            "version": "1.0",
            "source": "example_data",
            "processed": "true"
        }
    
    # Adiciona atributos de metadados
    modified_root = add_metadata_attributes(xml_content, metadata)
    
    # Salva em arquivo com nome aleatório
    filepath = save_xml_to_file(modified_root, directory=args.output_dir)
    
    print(f"XML modificado salvo em: {filepath}")
    
    # Mostra os metadados adicionados
    print(f"\nMetadados adicionados: {metadata}")
    
    # Mostra um exemplo de como ficou o XML (apenas o elemento raiz)
    print("\nExemplo de elemento com metadados (raiz):")
    print(ET.tostring(modified_root, encoding='unicode')[:200] + "..." if len(ET.tostring(modified_root, encoding='unicode')) > 200 else ET.tostring(modified_root, encoding='unicode'))

if __name__ == "__main__":
    main()