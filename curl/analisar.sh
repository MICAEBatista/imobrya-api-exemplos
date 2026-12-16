#!/bin/bash
# Análise de contrato a partir de um PDF (escaneado também funciona). Use: ./analisar.sh contrato.pdf
PDF_B64=$(base64 -w0 "${1:?informe o PDF}")
curl -sS --max-time 400 https://imobryaia.online/v1/contratos/analisar \
  -H "Authorization: Bearer $IMOBRYA_API_KEY" -H "Content-Type: application/json" \
  -d "{\"tipo\": \"locacao-residencial\", \"pdf_base64\": \"$PDF_B64\"}"
# Para enviar texto em vez de PDF: -d '{"tipo": "locacao-residencial", "texto": "CONTRATO DE LOCAÇÃO..."}'
# Tipos: locacao-residencial, locacao-comercial, locacao-temporada, compra-venda-a-vista, compra-venda-financiamento,
#        promessa-compra-venda, intermediacao-corretagem, administracao-imovel, cessao-direitos, distrato-rescisao
