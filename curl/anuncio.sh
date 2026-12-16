#!/bin/bash
# Anúncio completo a partir da ficha do imóvel. Obrigatórios: finalidade, tipo e cidade.
curl -sS --max-time 120 https://imobryaia.online/v1/imoveis/anuncio \
  -H "Authorization: Bearer $IMOBRYA_API_KEY" -H "Content-Type: application/json" -d '{
  "imovel": {
    "finalidade": "venda", "tipo": "Apartamento", "bairro": "Setor Bueno", "cidade": "Goiânia", "uf": "GO",
    "preco": 650000, "condominio": 780, "iptu_anual": 2400, "area_util": 98, "quartos": 3, "suites": 1,
    "banheiros": 2, "vagas": 2, "caracteristicas": ["varanda gourmet", "armários planejados"],
    "itens_condominio": ["piscina", "academia", "portaria 24h"], "observacoes": "Sol da manhã, reformado em 2022.",
    "tom": "padrao"
  }
}'
