// Cliente mínimo da API IMOBRYA IA (Node.js 18+, sem dependências).
const BASE = 'https://imobryaia.online/v1';
const CHAVE = process.env.IMOBRYA_API_KEY;
if (!CHAVE) throw new Error('Defina a variável de ambiente IMOBRYA_API_KEY');

export async function imobrya(caminho, corpo, { timeoutMs = 6 * 60 * 1000 } = {}) {
  const r = await fetch(BASE + caminho, {
    method: corpo === undefined ? 'GET' : 'POST',
    headers: { Authorization: 'Bearer ' + CHAVE, 'Content-Type': 'application/json' },
    body: corpo === undefined ? undefined : JSON.stringify(corpo),
    signal: AbortSignal.timeout(timeoutMs),
  });
  // Chamadas longas recebem espaços em branco enquanto processam (para a conexão não cair): o JSON vem no fim.
  const dados = JSON.parse((await r.text()).trim());
  if (!r.ok || dados.erro) throw Object.assign(new Error(dados.erro?.mensagem || 'Erro ' + r.status), { status: r.status, dados });
  return dados;
}
