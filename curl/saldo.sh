#!/bin/bash
# Saldo, gasto do dia/mês e limites configurados no painel.
curl -sS https://imobryaia.com.br/v1/saldo -H "Authorization: Bearer $IMOBRYA_API_KEY"
