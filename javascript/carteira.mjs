import { imobrya } from './imobrya.mjs';
const carteira = 'imobiliaria-silva';
// 1) guardar leads (grátis) — envie só o que mudou; não envie telefone/e-mail
await imobrya('/carteira/leads', { carteira, leads: [
  { id: '123', nome: 'Maria', etapa: 'contato', ultima_interacao: '2026-09-02', perfil: { finalidade: 'venda', bairros: ['Setor Bueno'], preco_max: 700000, quartos_min: 3 }, notas: 'Quer perto do parque.' },
] });
// 2) imóvel novo → clientes certos com mensagem pronta
const m = await imobrya('/carteira/match', { carteira, max_leads: 10, imovel: { id: 'I-101', finalidade: 'venda', tipo: 'Apartamento', bairro: 'Setor Bueno', preco: 650000, preco_anterior: 690000, quartos: 3 } });
for (const l of m.resultado.leads) console.log(l.id, l.score, l.motivos.join(' · '), '\n  ', l.abordagem?.mensagem);
// 3) fila do dia
const f = await imobrya('/carteira/priorizacao', { carteira, max_leads: 30 });
for (const x of f.resultado.fila) console.log(x.prioridade, x.id, x.acao, '|', x.lembrete ?? '');
