import datetime
from imobrya import imobrya
r = imobrya("/contratos/monitor-carteira", {
    "data_referencia": datetime.date.today().isoformat(),
    "indices_acumulados": {"IPCA": 0.0442, "IGPM": 0.0485},   # confira os índices oficiais do período
    "contratos": [{"id_contrato": "C-001", "cliente": "Maria Souza", "valor_atual": 2500, "data_inicio": "2025-01-10",
                   "data_fim": "2027-01-09", "mes_aniversario": 1, "indice": "IGPM",
                   "garantia": "seguro-fiança", "garantia_vencimento": "2026-12-30"}],   # opcional: alerta de vencimento da garantia
})
for c in r["resultado"]["contratos"]:
    print(c["id_contrato"], c["status"], (c.get("reajuste") or {}).get("valor_reajustado", ""), (c.get("garantia") or {}).get("status", ""), "\n", c.get("notificacao") or "")
