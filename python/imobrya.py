"""Cliente mínimo da API IMOBRYA IA (Python 3, só biblioteca padrão)."""
import json, os, urllib.request, urllib.error

BASE = "https://imobryaia.online/v1"
CHAVE = os.environ.get("IMOBRYA_API_KEY") or exit("Defina a variável de ambiente IMOBRYA_API_KEY")

def imobrya(caminho, corpo=None, timeout=400):
    req = urllib.request.Request(BASE + caminho, method="GET" if corpo is None else "POST",
                                 data=None if corpo is None else json.dumps(corpo).encode(),
                                 headers={"Authorization": "Bearer " + CHAVE, "Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=timeout) as r:
            dados = json.loads(r.read().decode().strip())   # chamadas longas recebem espaços antes do JSON
    except urllib.error.HTTPError as e:
        dados = json.loads(e.read().decode().strip() or "{}")
        raise RuntimeError(f"{e.code}: {dados.get('erro', {}).get('mensagem', 'erro')}") from None
    return dados
