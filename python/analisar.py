# python3 analisar.py contrato.pdf
import base64, sys
from imobrya import imobrya
pdf = base64.b64encode(open(sys.argv[1], "rb").read()).decode()
r = imobrya("/contratos/analisar", {"tipo": "locacao-residencial", "pdf_base64": pdf})
print("Cobrado: R$", r["cobrado"], "| nota:", r["resultado"]["nota_risco"], r["resultado"]["faixa_risco"])
for a in r["resultado"]["achados"]:
    print(f"[{a['gravidade']}] {a['titulo']} — {a.get('clausula') or ''}")
