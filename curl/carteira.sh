#!/bin/bash
# Inteligência de carteira: guarde os leads uma vez (grátis) e rode quando quiser.
H=(-H "Authorization: Bearer $IMOBRYA_API_KEY" -H "Content-Type: application/json")
BASE=https://imobryaia.com.br/v1/carteira

# 1) Guardar/atualizar leads (envie só os campos que mudaram; o resto é mantido). Não envie telefone/e-mail.
curl -sS "${H[@]}" $BASE/leads -d '{"carteira": "imobiliaria-silva", "leads": [
  {"id": "123", "nome": "Maria", "etapa": "contato", "ultima_interacao": "2026-09-02",
   "perfil": {"finalidade": "venda", "bairros": ["Setor Bueno"], "preco_max": 700000, "quartos_min": 3},
   "notas": "Achou caro o anterior. Quer perto do parque."}
]}'

# 2) Entrou um imóvel: mande só o imóvel (ele fica guardado) e receba os clientes certos com a mensagem pronta.
curl -sS "${H[@]}" $BASE/match -d '{"carteira": "imobiliaria-silva", "max_leads": 10, "imovel":
  {"id": "I-101", "finalidade": "venda", "tipo": "Apartamento", "bairro": "Setor Bueno", "preco": 650000,
   "preco_anterior": 690000, "quartos": 3, "caracteristicas": ["varanda gourmet"]}}'

# 3) Fila do dia do corretor + descartes para rever
curl -sS "${H[@]}" $BASE/priorizacao -d '{"carteira": "imobiliaria-silva", "max_leads": 30, "max_auditoria": 10}'

# 4) Reativação de leads parados com imóveis novos ou que baixaram de preço
curl -sS "${H[@]}" $BASE/reativacao -d '{"carteira": "imobiliaria-silva", "dias_inatividade": 45, "max_leads": 20}'

# Cargas grandes: até 20.000 leads por chamada; comprima com gzip e envie "Content-Encoding: gzip".
