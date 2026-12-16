# python3 comparar.py versao1.txt versao2.txt
import sys
from imobrya import imobrya
r = imobrya("/contratos/comparar", {"texto_original": open(sys.argv[1]).read(), "texto_revisado": open(sys.argv[2]).read()})
print(r["resultado"]["resumo_geral"])
for a in r["resultado"]["alteracoes"]:
    print(f"[{a['severidade']}] {a.get('clausula') or ''}: {a['impacto']}")
