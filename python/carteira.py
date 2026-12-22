from imobrya import imobrya
carteira = "imobiliaria-silva"
# 1) guardar leads (grátis) — envie só o que mudou; não envie telefone/e-mail
imobrya("/carteira/leads", {"carteira": carteira, "leads": [
    {"id": "123", "nome": "Maria", "etapa": "contato", "ultima_interacao": "2026-09-02",
     "perfil": {"finalidade": "venda", "bairros": ["Setor Bueno"], "preco_max": 700000, "quartos_min": 3}, "notas": "Quer perto do parque."}]})
# 2) imóvel novo → clientes certos com mensagem pronta
m = imobrya("/carteira/match", {"carteira": carteira, "max_leads": 10,
    "remetente": {"nome": "Ana", "empresa": "Imobiliária Sol"},   # opcional: quem liga
    "imovel": {
    "id": "I-101", "finalidade": "venda", "tipo": "Apartamento", "bairro": "Setor Bueno", "preco": 650000, "preco_anterior": 690000, "quartos": 3}})
for l in m["resultado"]["leads"]:
    print(l["id"], l["score"], " · ".join(l["motivos"]), "\n  ", (l.get("abordagem") or {}).get("mensagem"))
# 3) fila do dia
f = imobrya("/carteira/priorizacao", {"carteira": carteira, "max_leads": 30})
for x in f["resultado"]["fila"]:
    print(x["prioridade"], x["id"], x["acao"], "|", x.get("lembrete") or "")
