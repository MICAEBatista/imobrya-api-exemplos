import { imobrya } from './imobrya.mjs';
const r = await imobrya('/contratos/monitor-carteira', {
  data_referencia: new Date().toISOString().slice(0, 10),
  indices_acumulados: { IPCA: 0.0442, IGPM: 0.0485 },   // confira os índices oficiais do período
  contratos: [{ id_contrato: 'C-001', cliente: 'Maria Souza', valor_atual: 2500, data_inicio: '2025-01-10', data_fim: '2027-01-09', mes_aniversario: 1, indice: 'IGPM' }],
});
for (const c of r.resultado.contratos) console.log(c.id_contrato, c.status, c.reajuste?.valor_reajustado ?? '', '\n', c.notificacao ?? '');
