import xml.etree.ElementTree as ET
import random
import string
import os

def add_metadata_attributes(xml_content, metadata_dict):
    """
    Adiciona atributos de metadados a elementos XML
    
    Args:
        xml_content (str): Conteúdo XML como string
        metadata_dict (dict): Dicionário com pares chave-valor para adicionar como atributos
    
    Returns:
        Element: Elemento XML com atributos adicionados
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Função recursiva para adicionar atributos a todos os elementos
    def add_attrs_recursive(element):
        # Adiciona os atributos de metadados ao elemento atual
        for key, value in metadata_dict.items():
            element.set(key, str(value))
        
        # Recursivamente adiciona atributos a todos os filhos
        for child in element:
            add_attrs_recursive(child)
    
    add_attrs_recursive(root)
    return root

def generate_random_filename(extension="xml"):
    """
    Gera um nome de arquivo aleatório
    
    Args:
        extension (str): Extensão do arquivo
    
    Returns:
        str: Nome de arquivo aleatório
    """
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    return f"{random_name}.{extension}"

def save_xml_to_file(element, filename):
    """
    Salva o elemento XML em um arquivo
    
    Args:
        element (Element): Elemento XML
        filename (str): Nome do arquivo para salvar
    """
    tree = ET.ElementTree(element)
    tree.write(filename, encoding="utf-8", xml_declaration=True)
    print(f"XML salvo em: {filename}")

def main():
    """
    Função principal que demonstra o uso do script
    """
    # Exemplo de conteúdo XML
    sample_xml = """<?xml version="1.0" encoding="UTF-8"?>
<root>
    <section id="1">
        <item name="exemplo1">Conteúdo 1</item>
        <item name="exemplo2">Conteúdo 2</item>
    </section>
    <section id="2">
        <item name="exemplo3">Conteúdo 3</item>
    </section>
</root>"""
    
    # Dicionário com metadados a serem adicionados
    metadata = {
        "source": "application_data",
        "version": "1.0",
        "created_date": "2023-10-31",
        "author": "XML_Processor",
        "processing_status": "completed"
    }
    
    # Adiciona os atributos de metadados
    modified_root = add_metadata_attributes(sample_xml, metadata)
    
    # Gera nome de arquivo aleatório
    random_filename = generate_random_filename("xml")
    
    # Salva o XML modificado
    save_xml_to_file(modified_root, random_filename)
    
    # Mostra o XML modificado
    print("XML com metadados adicionados:")
    print(ET.tostring(modified_root, encoding="unicode"))

def add_metadata_to_custom_xml(xml_content, metadata_dict, output_filename=None):
    """
    Função para adicionar metadados a um conteúdo XML personalizado
    
    Args:
        xml_content (str): Conteúdo XML como string
        metadata_dict (dict): Dicionário com pares chave-valor para adicionar como atributos
        output_filename (str, optional): Nome do arquivo de saída (se None, será gerado aleatoriamente)
    
    Returns:
        str: Nome do arquivo salvo
    """
    modified_root = add_metadata_attributes(xml_content, metadata_dict)
    
    if output_filename is None:
        output_filename = generate_random_filename("xml")
    
    save_xml_to_file(modified_root, output_filename)
    return output_filename

if __name__ == "__main__":
    main()