#!/bin/bash
# Vencimentos e reajustes de uma carteira de contratos de locação.
curl -sS https://imobryaia.online/v1/contratos/monitor-carteira \
  -H "Authorization: Bearer $IMOBRYA_API_KEY" -H "Content-Type: application/json" -d '{
  "data_referencia": "2026-12-16",
  "indices_acumulados": { "IPCA": 0.0442, "IGPM": 0.0485 },
  "contratos": [
    { "id_contrato": "C-001", "cliente": "Maria Souza", "valor_atual": 2500.00, "data_inicio": "2025-01-10",
      "data_fim": "2027-01-09", "mes_aniversario": 1, "indice": "IGPM" }
  ]
}'
# Confira sempre os índices oficiais do período (FGV para o IGP-M, IBGE para o IPCA).
