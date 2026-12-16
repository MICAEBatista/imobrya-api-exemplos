#!/bin/bash
# Compara duas versões de um contrato. Use: ./comparar.sh versao1.txt versao2.txt
python3 - "$1" "$2" <<'PY' | curl -sS --max-time 400 https://imobryaia.online/v1/contratos/comparar \
  -H "Authorization: Bearer $IMOBRYA_API_KEY" -H "Content-Type: application/json" -d @-
import json, sys
print(json.dumps({"texto_original": open(sys.argv[1]).read(), "texto_revisado": open(sys.argv[2]).read()}))
PY
