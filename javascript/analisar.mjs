// node analisar.mjs contrato.pdf
import { readFile } from 'node:fs/promises';
import { imobrya } from './imobrya.mjs';
const pdf = (await readFile(process.argv[2])).toString('base64');
const r = await imobrya('/contratos/analisar', { tipo: 'locacao-residencial', pdf_base64: pdf });
console.log('Cobrado: R$', r.cobrado, '| nota de risco:', r.resultado.nota_risco, r.resultado.faixa_risco);
for (const a of r.resultado.achados) console.log(`[${a.gravidade}] ${a.titulo} — ${a.clausula ?? ''}`);
