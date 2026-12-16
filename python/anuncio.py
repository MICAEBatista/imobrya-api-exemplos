from imobrya import imobrya
r = imobrya("/imoveis/anuncio", {"imovel": {
    "finalidade": "venda", "tipo": "Apartamento", "bairro": "Setor Bueno", "cidade": "Goiânia", "preco": 650000, "condominio": 780,
    "area_util": 98, "quartos": 3, "suites": 1, "vagas": 2, "caracteristicas": ["varanda gourmet"], "itens_condominio": ["piscina"], "tom": "padrao"}})
print(r["resultado"]["titulo"], "\n\n", r["resultado"]["descricao_portal"], "\n\nWhatsApp:\n", r["resultado"]["texto_whatsapp"])
