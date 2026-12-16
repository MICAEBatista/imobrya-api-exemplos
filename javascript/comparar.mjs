// node comparar.mjs versao1.txt versao2.txt
import { readFile } from 'node:fs/promises';
import { imobrya } from './imobrya.mjs';
const [o, r2] = await Promise.all(process.argv.slice(2, 4).map((f) => readFile(f, 'utf8')));
const r = await imobrya('/contratos/comparar', { texto_original: o, texto_revisado: r2 });
console.log(r.resultado.resumo_geral);
for (const a of r.resultado.alteracoes) console.log(`[${a.severidade}] ${a.clausula ?? ''}: ${a.impacto}`);
