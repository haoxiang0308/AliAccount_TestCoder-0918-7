from add_xml_metadata import add_metadata_to_custom_xml
import xml.etree.ElementTree as ET

# Exemplo de uso da função com XML personalizado
custom_xml = """<?xml version="1.0" encoding="UTF-8"?>
<catalog>
    <book id="1">
        <title>Livro 1</title>
        <author>Autor 1</author>
    </book>
    <book id="2">
        <title>Livro 2</title>
        <author>Autor 2</author>
    </book>
</catalog>"""

# Metadados personalizados
custom_metadata = {
    "catalog_id": "CAT001",
    "publisher": "Editora Exemplo",
    "year": "2023",
    "license": "CC-BY",
    "last_updated": "2023-10-31T10:30:00Z"
}

# Adiciona metadados e salva em arquivo com nome aleatório
filename = add_metadata_to_custom_xml(custom_xml, custom_metadata)

print(f"\nExemplo completo salvo em: {filename}")

# Demonstração de como usar com nome de arquivo específico
filename2 = add_metadata_to_custom_xml(custom_xml, custom_metadata, "meu_catalogo.xml")
print(f"Exemplo com nome específico salvo em: {filename2}")